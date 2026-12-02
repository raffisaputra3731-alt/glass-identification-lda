# ============================================
# PROJECT APG - GLASS IDENTIFICATION
# METODE ANALISIS DISKRIMINAN LINEAR (LDA)
# ============================================

# 1. Import Package
library(MASS)
library(ggplot2)
library(MVN)
library(biotools)
library(corrplot)

# 2. Import Dataset
file_data <- file.choose()
print(file_data)
data <- read.csv(file_data, header = FALSE)

colnames(data) <- c("ID", "RI", "Na", "Mg", "Al",
                    "Si", "K", "Ca", "Ba", "Fe", "Type")

data <- data[, -1]
data$Type <- factor(data$Type)

print(head(data))
print(dim(data))
print(str(data))

# 3. Statistik Deskriptif
print(summary(data))
print(table(data$Type))
print(prop.table(table(data$Type)) * 100)

print(colSums(is.na(data)))

print(aggregate(data[, 1:9],
                by = list(Type = data$Type),
                FUN = mean))

print(aggregate(data[, 1:9],
                by = list(Type = data$Type),
                FUN = sd))

# 4. Visualisasi Boxplot
data_long <- reshape(data,
                     varying = names(data)[1:9],
                     v.names = "Value",
                     timevar = "Variable",
                     times = names(data)[1:9],
                     direction = "long")

ggplot(data_long, aes(x = Type, y = Value, fill = Type)) +
  geom_boxplot() +
  facet_wrap(~Variable, scales = "free") +
  labs(title = "Distribusi Variabel Berdasarkan Jenis Kaca",
       x = "Jenis Kaca", y = "Nilai") +
  theme_minimal()

# 5. Uji Normalitas Multivariat Mardia
hasil_normalitas <- list()

for (i in levels(data$Type)) {
  data_kelompok <- subset(data, Type == i)[, 1:9]
  
  hasil_normalitas[[i]] <- tryCatch(
    mvn(data = data_kelompok, mvn_test = "mardia"),
    error = function(e) {
      message("Kelompok ", i, " tidak dapat diuji: ", e$message)
      NULL
    }
  )
}

hasil_normalitas

# 6. Uji Homogenitas Matriks Kovarians
hasil_boxm <- boxM(data[, 1:9], data$Type)
print(hasil_boxm)

# 7. Korelasi Antarvariabel
cor_matrix <- cor(data[, 1:9])
print(round(cor_matrix, 3))

corrplot(cor_matrix, method = "color",
         type = "upper", addCoef.col = "black",
         tl.col = "black", tl.srt = 45)

# 8. Pembagian Data Training dan Testing
set.seed(123)

index <- unlist(lapply(split(seq_len(nrow(data)), data$Type),
                       function(x) sample(x, floor(0.7 * length(x)))))

train <- data[index, ]
test <- data[-index, ]

print(table(train$Type))
print(table(test$Type))

# 9. Pembentukan Model LDA
model_lda <- lda(Type ~ RI + Na + Mg + Al + Si +
                   K + Ca + Ba + Fe, data = train)

print(model_lda)
print(model_lda$scaling)

# Proporsi Keragaman Diskriminan
eigen_lda <- model_lda$svd^2
proporsi_lda <- eigen_lda / sum(eigen_lda)

print(proporsi_lda)
print(cumsum(proporsi_lda))

# 10. Prediksi Data Testing
prediksi <- predict(model_lda, newdata = test)

hasil_klasifikasi <- data.frame(
  Aktual = test$Type,
  Prediksi = prediksi$class
)

print(head(hasil_klasifikasi, 20))

# 11. Confusion Matrix
conf_matrix <- table(
  Aktual = test$Type,
  Prediksi = prediksi$class
)

print(conf_matrix)

# 12. Evaluasi Klasifikasi
akurasi <- sum(diag(conf_matrix)) / sum(conf_matrix) * 100
error_rate <- 100 - akurasi

sensitivity <- diag(conf_matrix) / rowSums(conf_matrix)
precision <- diag(conf_matrix) / colSums(conf_matrix)
balanced_accuracy <- mean(sensitivity, na.rm = TRUE) * 100

print(akurasi)
print(error_rate)
print(sensitivity)
print(precision)
print(balanced_accuracy)

# 13. Visualisasi Fungsi Diskriminan
hasil_plot <- data.frame(
  LD1 = prediksi$x[, 1],
  LD2 = prediksi$x[, 2],
  Type = test$Type
)

ggplot(hasil_plot, aes(x = LD1, y = LD2, color = Type)) +
  geom_point(size = 3, alpha = 0.8) +
  labs(title = "Visualisasi Fungsi Diskriminan",
       x = "LD1", y = "LD2", color = "Jenis Kaca") +
  theme_minimal()

# 14. Validasi Leave-One-Out Cross Validation
lda_cv <- lda(Type ~ RI + Na + Mg + Al + Si +
                K + Ca + Ba + Fe,
              data = data, CV = TRUE)

conf_cv <- table(
  Aktual = data$Type,
  Prediksi = lda_cv$class
)

print(conf_cv)

akurasi_cv <- sum(diag(conf_cv)) / sum(conf_cv) * 100

sensitivity_cv <- diag(conf_cv) / rowSums(conf_cv)
balanced_accuracy_cv <- mean(sensitivity_cv, na.rm = TRUE) * 100

print(akurasi_cv)
print(balanced_accuracy_cv)

# 15. Ringkasan Hasil
print(data.frame(
  Jumlah_Observasi = nrow(data),
  Jumlah_Prediktor = 9,
  Jumlah_Kelompok = nlevels(data$Type),
  Akurasi_Testing = akurasi,
  Balanced_Accuracy = balanced_accuracy,
  Akurasi_LOOCV = akurasi_cv,
  Balanced_Accuracy_LOOCV = balanced_accuracy_cv
))