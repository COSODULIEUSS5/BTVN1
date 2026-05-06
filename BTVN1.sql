/*
   GIẢI THÍCH:
   1. Quy tắc ưu tiên (Operator Precedence): 
      Trong tiêu chuẩn SQL, toán tử logic AND có độ ưu tiên cao hơn toán tử OR. 
      Thứ tự thực hiện sẽ là: NOT -> AND -> OR.

   2. Phân tích lỗi:
      Giả sử đoạn code lỗi có dạng: 
      WHERE ThanhPho = 'HCM' AND Quan = 'Quan 1' OR Quan = 'Quan 2'

      Do AND được ưu tiên, SQL sẽ hiểu điều kiện này là:
      (ThanhPho = 'HCM' AND Quan = 'Quan 1') OR (Quan = 'Quan 2')

   3. Kết quả sai lệch:
      - Hệ thống sẽ lấy đúng các bản ghi thuộc 'Quan 1' của 'HCM'.
      - Tuy nhiên, với 'Quan 2', do cụm (Quan = 'Quan 2') đứng riêng lẻ sau toán tử OR,
        SQL sẽ lấy TẤT CẢ bản ghi có Quận là 'Quan 2' ở BẤT KỲ thành phố nào (Hà Nội, Đà Nẵng...),
        chứ không chỉ riêng ở TP.HCM.

   4. Cách khắc phục:
      Sử dụng dấu ngoặc đơn () để nhóm các điều kiện OR lại với nhau, buộc SQL phải 
      thực hiện phép toán trong ngoặc trước khi xét đến điều kiện AND.
*/

-- 1. Đoạn code bị LỖI (Ví dụ minh họa)
SELECT * 
FROM DonHang
WHERE ThanhPho = N'TP.HCM' 
  AND Quan = N'Quận 1' OR Quan = N'Quận 2'; 
-- Giải thích: SQL thực hiện (ThanhPho = 'TP.HCM' AND Quan = 'Quận 1') trước.

-- 2. Đoạn code ĐÚNG (Đã khắc phục)
SELECT * 
FROM DonHang
WHERE ThanhPho = N'TP.HCM' 
  AND (Quan = N'Quận 1' OR Quan = N'Quận 2');
-- Giải thích: Dấu ngoặc giúp cố định phạm vi tìm kiếm chỉ nằm trong TP.HCM.

-- Hoặc cách viết tối ưu hơn bằng toán tử IN:
SELECT * 
FROM DonHang
WHERE ThanhPho = N'TP.HCM' 
  AND Quan IN (N'Quận 1', N'Quận 2');
