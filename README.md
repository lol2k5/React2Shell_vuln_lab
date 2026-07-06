# Hướng dẫn cài đặt và chạy chương trình thực nghiệm

---

## 1. Tải mã nguồn

Có thể lấy mã nguồn theo một trong hai cách sau:

### Cách 1: Tải từ Folder nghiệm thu cục bộ

- Mở thư mục CODE của nhóm.
- Sao chép toàn bộ thư mục mang tên `React2Shell_vuln_lab` vào máy tính của bạn.

### Cách 2: Clone từ GitHub

Mở Terminal hoặc Command Prompt/PowerShell và thực hiện lệnh:

```bash
git clone https://github.com/lol2k5/React2Shell_vuln_lab
```

Di chuyển vào thư mục dự án:

```bash
cd React2Shell_vuln_lab
```

---

## 2. Cấu hình và khởi chạy môi trường với Docker

Quá trình dựng kiến trúc hệ thống, cài đặt thư viện phụ thuộc và thiết lập mạng nội bộ giữa các máy (máy chủ mục tiêu, máy tấn công) được thực hiện hoàn toàn tự động thông qua Docker Compose.

**Yêu cầu về tài nguyên và thời gian:**
- **Không gian lưu trữ:** Máy tính triển khai cần có ít nhất **10GB bộ nhớ trống** để phục vụ quá trình tải xuống, giải nén và lưu trữ các Docker image cấu thành phòng lab.
- **Thời gian thiết lập:** Quá trình tải và biên dịch toàn bộ kiến trúc lab trong lần đầu tiên cài đặt có thể mất **nhiều hơn 8 phút** tùy thuộc vào tốc độ đường truyền mạng và hiệu năng phần cứng của máy.

Mở Terminal tại thư mục chứa tệp `docker-compose.yml` và chạy câu lệnh sau để bắt đầu quá trình dựng:

```bash
docker compose up -d --build
```

---

## 3. Kiểm tra trạng thái hệ thống

Sau khi câu lệnh thực thi hoàn tất:

- Hãy đợi vài giây để các container khởi động hoàn chỉnh và đi vào trạng thái ổn định (`healthy` hoặc `running`).
- Khi hệ thống báo trạng thái sẵn sàng, môi trường lab đã được thiết lập thành công để chuyển dịch sang các bước thực hiện kịch bản khai thác PoC (RCE, Reverse Shell, Backdoor).

---

## 4. Hướng dẫn cài đặt Docker (Yêu cầu tiên quyết)

Để khởi chạy được hệ thống lab thông qua Docker Compose, máy tính của cần phải được cài đặt sẵn một trong các công cụ hỗ trợ môi trường ảo hóa sau:

### Tải về Docker Desktop (Hỗ trợ Windows, macOS, Linux)

Giao diện trực quan, dễ quản lý dành cho môi trường máy cá nhân:
Đường dẫn tải xuống từ trang chủ: https://www.docker.com/products/docker-desktop/

### Cài đặt Docker Engine trên Linux (Debian / Ubuntu / Kali Linux)

Nếu thực hiện triển khai phòng lab trên môi trường dòng lệnh Linux thuần túy, vui lòng chạy các lệnh sau theo thứ tự:

1. Cập nhật hệ thống và cài đặt các gói bổ trợ:
```bash
sudo apt update && sudo apt install -y ca-certificates curl gnupg
```

2. Cài đặt khóa GPG chính thức của Docker để xác thực gói:
```bash
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.google.com/linux/debian/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg
```

3. Thiết lập cấu hình kho lưu trữ (Repository) cho APT:
```bash
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/debian $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
```

4. Cài đặt các thành phần cốt lõi của Docker và Docker Compose Plugin:
```bash
sudo apt update && sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```
5. Khởi động và thiết lập dịch vụ Docker chạy cùng hệ thống:
```bash
sudo systemctl enable --now docker
```

---

## Lưu ý

- **Tránh xung đột cổng:** Đảm bảo các cổng mạng cần thiết trên máy host không bị chiếm dụng bởi bất kỳ ứng dụng nào khác trước khi khởi chạy lệnh `docker compose up`.
- **Phạm vi an toàn:** Toàn bộ tiến trình khai thác thực nghiệm chỉ được phép diễn ra nội bộ trong vùng mạng ảo độc lập (`bridge network`) do Docker thiết lập riêng cho phòng lab này để đảm bảo an toàn tuyệt đối cho hệ thống vật lý xung quanh.
- **Kiểm tra kết nối:** Nếu gặp lỗi trong quá trình kéo ứng dụng hoặc tải package, hãy kiểm tra lại cấu hình DNS hoặc kết nối mạng Internet của máy cài đặt.
"""
