# create-users.sh

# --- Создание пользователя support-engineer ---
# 1. Создаем приватный ключ
openssl genrsa -out support-engineer.key 2048

# 2. Создаем запрос на подписание сертификата (CSR)
# Указываем группу 'support-viewers', к которой принадлежит пользователь
openssl req -new -key support-engineer.key -out support-engineer.csr -subj "/CN=support-engineer/O=support-viewers"

# 3. Подписываем CSR с помощью CA кластера Minikube
openssl x509 -req -in support-engineer.csr -CA ~/.minikube/ca.crt -CAkey ~/.minikube/ca.key -CAcreateserial -out support-engineer.crt -days 365

# --- Создание пользователя security-specialist ---
# 1. Создаем приватный ключ
openssl genrsa -out security-specialist.key 2048

# 2. Создаем запрос на подписание сертификата (CSR)
# Указываем группу 'security-specialists'
openssl req -new -key security-specialist.key -out security-specialist.csr -subj "/CN=security-specialist/O=security-specialists"

# 3. Подписываем CSR
openssl x509 -req -in security-specialist.csr -CA ~/.minikube/ca.crt -CAkey ~/.minikube/ca.key -CAcreateserial -out security-specialist.crt -days 365

echo "Сертификаты для пользователей 'support-engineer' и 'security-specialist' созданы"