import 'package:flutter/material.dart';

void main() => runApp(const FastGoApp());

const brand = Color(0xFF087A4B);
const ink = Color(0xFF17231D);

class FastGoApp extends StatelessWidget {
  const FastGoApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'FastGo Courier',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: brand),
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF6F8F7),
      appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: ink),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true, fillColor: Colors.white, border: OutlineInputBorder(),
      ),
    ),
    home: const LoginScreen(),
  );
}

class DemoData {
  static final parcels = <Parcel>[
    Parcel('FG10021', 'রহিম স্টোর', 'ঢাকা', 'চট্টগ্রাম', 'In Transit', 120),
    Parcel('FG10022', 'নূর ফ্যাশন', 'মিরপুর', 'মোহাখালী', 'Pending', 80),
    Parcel('FG10023', 'ABC Shop', 'উত্তরা', 'ধানমন্ডি', 'Delivered', 100),
  ];
  static final riders = <Rider>[
    Rider('FG-R001', 'রাকিব', 4.8, 126, true),
    Rider('FG-R002', 'সুমন', 4.6, 89, true),
    Rider('FG-R003', 'আরিফ', 4.9, 210, false),
  ];
}

class Parcel {
  final String id, merchant, from, to, status;
  final int charge;
  Parcel(this.id, this.merchant, this.from, this.to, this.status, this.charge);
}

class Rider {
  final String id, name;
  final double rating;
  final int deliveries;
  final bool online;
  Rider(this.id, this.name, this.rating, this.deliveries, this.online);
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String role = 'Customer';
  bool register = false;
  final name = TextEditingController();
  final phone = TextEditingController();
  final pass = TextEditingController();

  @override
  void dispose() { name.dispose(); phone.dispose(); pass.dispose(); super.dispose(); }

  void toast(String s) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 480),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SizedBox(height: 15),
          const CircleAvatar(radius: 38, backgroundColor: brand,
            child: Icon(Icons.local_shipping, color: Colors.white, size: 42)),
          const SizedBox(height: 12),
          const Text('FastGo Courier', textAlign: TextAlign.center,
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const Text('আপনার পার্সেল, আমাদের দায়িত্ব', textAlign: TextAlign.center),
          const SizedBox(height: 25),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('লগইন')),
              ButtonSegment(value: true, label: Text('রেজিস্ট্রেশন')),
            ],
            selected: {register}, onSelectionChanged: (v) => setState(() => register = v.first),
          ),
          const SizedBox(height: 18),
          const Text('অ্যাকাউন্টের ধরন', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Wrap(spacing: 8, children: [
            _role('Customer', 'কাস্টমার'), _role('Merchant', 'মার্চেন্ট'), _role('Rider', 'রাইডার'),
          ]),
          const SizedBox(height: 14),
          if (register) ...[
            TextField(controller: name, decoration: const InputDecoration(labelText: 'পূর্ণ নাম')),
            const SizedBox(height: 12),
          ],
          TextField(controller: phone, keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'মোবাইল নম্বর', hintText: '01XXXXXXXXX')),
          const SizedBox(height: 12),
          TextField(controller: pass, obscureText: true,
            decoration: const InputDecoration(labelText: 'পাসওয়ার্ড')),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              if (phone.text.trim().isEmpty || pass.text.isEmpty || (register && name.text.trim().isEmpty)) {
                toast('সব প্রয়োজনীয় তথ্য পূরণ করুন'); return;
              }
              Navigator.push(context, MaterialPageRoute(
                builder: (_) => OtpScreen(role: role, phone: phone.text.trim())));
            },
            child: Text(register ? 'অ্যাকাউন্ট তৈরি ও OTP' : 'লগইন ও OTP'),
          ),
          const Divider(height: 30),
          OutlinedButton.icon(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminLoginScreen())),
            icon: const Icon(Icons.admin_panel_settings), label: const Text('Admin Login'),
          ),
          const Text('Admin সাধারণ রেজিস্ট্রেশন থেকে অ্যাকাউন্ট খুলতে পারবে না।',
            textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black54)),
        ]),
      ),
    ))),
  );

  Widget _role(String value, String label) => ChoiceChip(
    label: Text(label), selected: role == value, onSelected: (_) => setState(() => role = value));
}

class OtpScreen extends StatefulWidget {
  final String role, phone;
  const OtpScreen({super.key, required this.role, required this.phone});
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}
class _OtpScreenState extends State<OtpScreen> {
  final otp = TextEditingController();
  @override
  void dispose() { otp.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('মোবাইল যাচাই')),
    body: Padding(padding: const EdgeInsets.all(22), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Icon(Icons.sms_outlined, size: 58, color: brand),
      const SizedBox(height: 15),
      const Text('OTP Verification', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
      Text('নম্বর: ${widget.phone}', textAlign: TextAlign.center),
      const SizedBox(height: 20),
      TextField(controller: otp, keyboardType: TextInputType.number, maxLength: 6,
        decoration: const InputDecoration(labelText: '৬ সংখ্যার OTP')),
      FilledButton(onPressed: () {
        if (otp.text.trim().length != 6) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('৬ সংখ্যার OTP লিখুন')));
          return;
        }
        Navigator.pushAndRemoveUntil(context,
          MaterialPageRoute(builder: (_) => HomeShell(role: widget.role)), (_) => false);
      }, child: const Text('যাচাই করুন')),
      const SizedBox(height: 10),
      const Text('ডেমো: SMS পাঠানো/সার্ভার যাচাই এখনো যুক্ত হয়নি। যেকোনো ৬ ডিজিটে পরের স্ক্রিন খুলবে।',
        style: TextStyle(fontSize: 12, color: Colors.black54), textAlign: TextAlign.center),
    ])),
  );
}

class AdminLoginScreen extends StatelessWidget {
  const AdminLoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final id = TextEditingController(), pw = TextEditingController();
    return Scaffold(appBar: AppBar(title: const Text('Admin Login')),
      body: Padding(padding: const EdgeInsets.all(22), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Icon(Icons.admin_panel_settings, color: brand, size: 60),
        const Text('FastGo Admin', textAlign: TextAlign.center, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 22),
        TextField(controller: id, decoration: const InputDecoration(labelText: 'Admin ID')),
        const SizedBox(height: 12),
        TextField(controller: pw, obscureText: true, decoration: const InputDecoration(labelText: 'Password')),
        const SizedBox(height: 18),
        FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Demo only: secure Admin authentication/backend not connected'))),
          child: const Text('Login')),
      ])));
  }
}

class HomeShell extends StatefulWidget {
  final String role;
  const HomeShell({super.key, required this.role});
  @override
  State<HomeShell> createState() => _HomeShellState();
}
class _HomeShellState extends State<HomeShell> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final admin = widget.role == 'Admin';
    final titles = admin ? ['Overview', 'Parcels', 'Riders', 'Accounts']
      : widget.role == 'Rider' ? ['Home', 'Requests', 'Earnings', 'Profile']
      : widget.role == 'Merchant' ? ['Home', 'Bookings', 'COD & Wallet', 'Profile']
      : ['Home', 'Book Parcel', 'Track', 'Profile'];
    final pages = admin
      ? [const AdminOverview(), const AdminParcels(), const AdminRiders(), const AccountsPage()]
      : widget.role == 'Rider'
        ? [const RoleHome(role: 'Rider'), const RiderRequests(), const AccountsPage(), const ProfilePage(role: 'Rider')]
        : widget.role == 'Merchant'
          ? [const RoleHome(role: 'Merchant'), const BookingPage(), const AccountsPage(), const ProfilePage(role: 'Merchant')]
          : [const RoleHome(role: 'Customer'), const BookingPage(), const TrackingPage(), const ProfilePage(role: 'Customer')];
    return Scaffold(
      appBar: AppBar(title: Text('FastGo Courier · ${titles[index]}'),
        actions: [IconButton(onPressed: () => Navigator.pushAndRemoveUntil(context,
          MaterialPageRoute(builder: (_) => const LoginScreen()), (_) => false),
          icon: const Icon(Icons.logout))]),
      body: pages[index],
      bottomNavigationBar: NavigationBar(selectedIndex: index,
        onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.inventory_2_outlined), label: 'Parcels'),
          NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Wallet'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ]),
    );
  }
}

class RoleHome extends StatelessWidget {
  final String role;
  const RoleHome({super.key, required this.role});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Text(role == 'Customer' ? 'কাস্টমার ড্যাশবোর্ড' : role == 'Merchant' ? 'মার্চেন্ট ড্যাশবোর্ড' : 'রাইডার ড্যাশবোর্ড',
      style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 14),
    const Row(children: [
      Expanded(child: StatCard(label: 'মোট পার্সেল', value: '১২')),
      SizedBox(width: 10),
      Expanded(child: StatCard(label: 'চলমান', value: '০৪')),
    ]),
    const SizedBox(height: 10),
    const Row(children: [
      Expanded(child: StatCard(label: 'সম্পন্ন', value: '০৮')),
      SizedBox(width: 10),
      Expanded(child: StatCard(label: 'বকেয়া', value: '৳৫০০')),
    ]),
    const SizedBox(height: 18),
    const Text('দ্রুত কাজ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    Card(child: ListTile(leading: const Icon(Icons.add_box, color: brand),
      title: const Text('নতুন পার্সেল বুকিং'), subtitle: const Text('Pickup ও delivery তথ্য দিন'))),
    Card(child: ListTile(leading: const Icon(Icons.location_searching, color: brand),
      title: const Text('পার্সেল ট্র্যাকিং'), subtitle: const Text('পার্সেলের বর্তমান অবস্থা দেখুন'))),
  ]);
}

class StatCard extends StatelessWidget {
  final String label, value;
  const StatCard({super.key, required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(15),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: Colors.black54)),
      const SizedBox(height: 7),
      Text(value, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: brand)),
    ])));
}

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});
  @override
  State<BookingPage> createState() => _BookingPageState();
}
class _BookingPageState extends State<BookingPage> {
  final sender = TextEditingController(), receiver = TextEditingController(),
    receiverPhone = TextEditingController(), pickup = TextEditingController(),
    delivery = TextEditingController(), item = TextEditingController();
  String payment = 'COD';
  @override
  void dispose() {
    sender.dispose(); receiver.dispose(); receiverPhone.dispose(); pickup.dispose(); delivery.dispose(); item.dispose(); super.dispose();
  }
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('নতুন পার্সেল বুকিং', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 14),
    _field(sender, 'প্রেরকের নাম'), _field(receiver, 'প্রাপকের নাম'),
    _field(receiverPhone, 'প্রাপকের মোবাইল', phone: true),
    _field(pickup, 'Pickup ঠিকানা'), _field(delivery, 'Delivery ঠিকানা'),
    _field(item, 'পণ্যের বিবরণ'),
    const SizedBox(height: 10),
    const Text('পেমেন্ট পদ্ধতি', style: TextStyle(fontWeight: FontWeight.bold)),
    DropdownButtonFormField<String>(value: payment, items: const [
      DropdownMenuItem(value: 'COD', child: Text('Cash on Delivery')),
      DropdownMenuItem(value: 'Prepaid', child: Text('আগে পেমেন্ট')),
    ], onChanged: (v) => setState(() => payment = v ?? 'COD')),
    const SizedBox(height: 14),
    FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking UI demo: server/database সংযোগ হলে বুকিং সংরক্ষণ হবে'))),
      child: const Text('পার্সেল বুক করুন')),
  ]);
  Widget _field(TextEditingController c, String label, {bool phone = false}) => Padding(
    padding: const EdgeInsets.only(bottom: 11),
    child: TextField(controller: c, keyboardType: phone ? TextInputType.phone : TextInputType.text,
      decoration: InputDecoration(labelText: label)));
}

class TrackingPage extends StatelessWidget {
  const TrackingPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('পার্সেল ট্র্যাকিং', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    const TextField(decoration: InputDecoration(labelText: 'Tracking ID', hintText: 'যেমন FG10021')),
    const SizedBox(height: 12),
    FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Demo tracking: real-time status API not connected'))),
      child: const Text('ট্র্যাক করুন')),
    const SizedBox(height: 16),
    ...DemoData.parcels.map((p) => ParcelTile(parcel: p)),
  ]);
}

class ParcelTile extends StatelessWidget {
  final Parcel parcel;
  const ParcelTile({super.key, required this.parcel});
  @override
  Widget build(BuildContext context) => Card(child: ListTile(
    leading: const CircleAvatar(child: Icon(Icons.inventory_2_outlined)),
    title: Text(parcel.id), subtitle: Text('${parcel.from} → ${parcel.to}\n${parcel.merchant}'),
    isThreeLine: true, trailing: Text(parcel.status, style: const TextStyle(fontSize: 11, color: brand))));
}

class AdminOverview extends StatelessWidget {
  const AdminOverview({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Admin Dashboard', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    const Wrap(spacing: 10, runSpacing: 10, children: [
      SizedBox(width: 155, child: StatCard(label: 'আজকের বুকিং', value: '১২৮')),
      SizedBox(width: 155, child: StatCard(label: 'Active Rider', value: '১৮')),
      SizedBox(width: 155, child: StatCard(label: 'মোট COD', value: '৳৮৫,০০০')),
      SizedBox(width: 155, child: StatCard(label: 'বকেয়া', value: '৳১২,৫০০')),
    ]),
    const SizedBox(height: 18),
    const Text('সাম্প্রতিক পার্সেল', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ...DemoData.parcels.map((p) => ParcelTile(parcel: p)),
  ]);
}

class AdminParcels extends StatelessWidget {
  const AdminParcels({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Parcel Management', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    ...DemoData.parcels.map((p) => Card(child: Column(children: [
      ParcelTile(parcel: p),
      Padding(padding: const EdgeInsets.fromLTRB(12, 0, 12, 12), child: Row(children: [
        Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Details'))),
        const SizedBox(width: 8),
        Expanded(child: FilledButton(onPressed: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => const AssignRiderPage())), child: const Text('Assign Rider'))),
      ])),
    ]))),
  ]);
}

class AssignRiderPage extends StatelessWidget {
  const AssignRiderPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Rider Assign')),
    body: ListView(padding: const EdgeInsets.all(16), children: [
      const Text('অনলাইন Rider নির্বাচন করুন', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      ...DemoData.riders.map((r) => Card(child: ListTile(
        leading: CircleAvatar(child: Text(r.name.characters.first)),
        title: Text('${r.name} · ${r.id}'),
        subtitle: Text('Rating ${r.rating} · ${r.deliveries} deliveries · ${r.online ? "Online" : "Offline"}'),
        trailing: r.online ? FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${r.name}-কে request পাঠানোর demo'))), child: const Text('Assign')) : const Text('Offline'),
      ))),
    ]));
}

class AdminRiders extends StatelessWidget {
  const AdminRiders({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Rider Management', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    ...DemoData.riders.map((r) => Card(child: ListTile(
      leading: const CircleAvatar(child: Icon(Icons.delivery_dining)),
      title: Text('${r.name} · ${r.id}'),
      subtitle: Text('Rating ${r.rating} · সফল ডেলিভারি ${r.deliveries}'),
      trailing: Icon(r.online ? Icons.circle : Icons.circle_outlined,
        color: r.online ? Colors.green : Colors.grey, size: 13),
    ))),
  ]);
}

class RiderRequests extends StatelessWidget {
  const RiderRequests({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Delivery Requests', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    ...DemoData.parcels.where((p) => p.status == 'Pending').map((p) => Card(child: Column(children: [
      ParcelTile(parcel: p),
      Padding(padding: const EdgeInsets.all(12), child: Row(children: [
        Expanded(child: OutlinedButton(onPressed: () {}, child: const Text('Reject'))),
        const SizedBox(width: 8),
        Expanded(child: FilledButton(onPressed: () {}, child: const Text('Accept'))),
      ])),
    ]))),
  ]);
}

class AccountsPage extends StatelessWidget {
  const AccountsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('হিসাব ও পেমেন্ট', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const StatCard(label: 'Rider পাওনা', value: '৳১২,৫০০'),
    const StatCard(label: 'Merchant পাওনা', value: '৳২৫,০০০'),
    const StatCard(label: 'কোম্পানিতে জমা COD', value: '৳৬০,০০০'),
    const SizedBox(height: 12),
    const Text('Rider হিসাব', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    ...DemoData.riders.map((r) => Card(child: ListTile(
      title: Text('${r.name} (${r.id})'), subtitle: const Text('মোট আয় ৳৫,০০০ · পরিশোধ ৳৩,০০০'),
      trailing: const Text('বাকি ৳২,০০০', style: TextStyle(color: Colors.red)),
    ))),
    const SizedBox(height: 10),
    const Text('Merchant হিসাব', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    const Card(child: ListTile(title: Text('ABC Shop'), subtitle: Text('COD ৳২০,০০০ · Paid ৳১৫,০০০'), trailing: Text('Due ৳৫,০০০'))),
  ]);
}

class ProfilePage extends StatelessWidget {
  final String role;
  const ProfilePage({super.key, required this.role});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 42)),
    const SizedBox(height: 12),
    Text('$role Profile', textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
    const Card(child: ListTile(leading: Icon(Icons.verified_user), title: Text('মোবাইল যাচাই'), subtitle: Text('Demo status'))),
    const Card(child: ListTile(leading: Icon(Icons.settings), title: Text('সেটিংস'))),
    const Card(child: ListTile(leading: Icon(Icons.support_agent), title: Text('সাপোর্ট'))),
  ]);
}
