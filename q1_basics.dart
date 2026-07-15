var vatRate = 0.07;
double calcTotal = 0.0;
void main() {
  var shopName = 'Dart Cafe';

  print('ชื่อร้าน: $shopName');
  print('อัตราภาษี (vatRate): $vatRate');

  print('---');

  List<String> categories = ['เครื่องดื่ม', 'ของคาว', 'ของหวาน'];
  var menu = {'ลาเต้': 55, 'ข้าวผัด': 60, 'ผัดกระเพราหมู': 45, 'นมเย็น': 35};
  print('หมวดเมนู: $categories');
  print('จำนวนเมนูทั้งหมด: ${categories.length} รายการ');
  print('ราคาลาเต้: ${menu['ลาเต้']} บาท');

  print('---');

  print('เมนูที่มีราคาเกิน 50 บาท:');
  for (var item in menu.entries) {
    if (item.value > 50) {
      print('${item.key}: ${item.value} บาท');
    }
  }
  print('---');

  describeNamed(int price, int qty, {double discount = 0.0}) {
    final subtotal = price * qty;
    final totalWithoutDiscount = subtotal * (1 + vatRate);
    final totalWithDiscount = (subtotal - discount) * (1 + vatRate);

    calcTotal = totalWithDiscount;

    print('ยอดสุทธิ (ไม่มีส่วนลด): $totalWithoutDiscount บาท');
    print('ยอดสุทธิ (มีส่วนลด $discount): $totalWithDiscount บาท');

    print('---');
  }

  String? coupon;
  int couponLength = coupon?.length ?? 0;
  print('ความยาวคูปอง: $couponLength');
  coupon ??= 'NO-COUPON';
  print('คูปองหลังกำหนดค่า : $coupon');
  describeNamed(55, 2, discount: 10.0);
}
