import 'package:flutter/material.dart';

void main() => runApp(const SFSocialApp());

const gold = Color(0xFFFFC857);
const bg = Color(0xFF0D1018);
const panel = Color(0xFF191E2A);
const muted = Color(0xFF9AA4B5);

class SFSocialApp extends StatefulWidget {
  const SFSocialApp({super.key});
  @override
  State<SFSocialApp> createState() => _SFSocialAppState();
}
class _SFSocialAppState extends State<SFSocialApp> {
  bool bengali = false;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'SF SOCIAL',
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: gold, brightness: Brightness.dark),
      useMaterial3: true,
    ),
    home: SocialShell(
      bengali: bengali,
      toggleLanguage: () => setState(() => bengali = !bengali),
    ),
  );
}

class SocialShell extends StatefulWidget {
  final bool bengali;
  final VoidCallback toggleLanguage;
  const SocialShell({super.key, required this.bengali, required this.toggleLanguage});
  @override
  State<SocialShell> createState() => _SocialShellState();
}
class _SocialShellState extends State<SocialShell> {
  int tab = 0;
  String t(String en, String bn) => widget.bengali ? bn : en;
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(t: t),
      VoiceClubPage(t: t),
      ChatPage(t: t),
      ProfilePage(t: t),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Text('SF SOCIAL', style: TextStyle(color: gold, fontWeight: FontWeight.w900, letterSpacing: 1)),
        actions: [
          TextButton(onPressed: widget.toggleLanguage, child: Text(widget.bengali ? 'EN' : 'বাংলা')),
          IconButton(onPressed: () => _notice(context, t('Notifications coming soon', 'নোটিফিকেশন শিগগিরই আসছে')), icon: const Icon(Icons.notifications_none)),
        ],
      ),
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), selectedIcon: const Icon(Icons.home), label: t('Home', 'হোম')),
          NavigationDestination(icon: const Icon(Icons.graphic_eq), label: t('Voice Club', 'ভয়েস ক্লাব')),
          NavigationDestination(icon: const Icon(Icons.chat_bubble_outline), label: t('Chat', 'চ্যাট')),
          NavigationDestination(icon: const Icon(Icons.person_outline), label: t('Profile', 'প্রোফাইল')),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final String Function(String, String) t;
  const HomePage({super.key, required this.t});
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(colors: [Color(0xFF49351B), Color(0xFF20202B)]),
          border: Border.all(color: gold.withOpacity(.65)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('WELCOME TO', style: TextStyle(color: gold, letterSpacing: 2)),
          const Text('SF SOCIAL', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text(t('Connect • Talk • Make Friends', 'যুক্ত হও • কথা বলো • বন্ধু বানাও'), style: const TextStyle(color: Colors.white70)),
        ]),
      ),
      const SizedBox(height: 22),
      _heading(t('Featured Voice Clubs', 'জনপ্রিয় ভয়েস ক্লাব')),
      const SizedBox(height: 10),
      _room(context, 'SF FRIENDS ZONE', '12 ${t('listening','জন শুনছেন')}', Icons.groups, const Color(0xFF6C5CE7)),
      _room(context, 'NIGHT TALK', '8 ${t('listening','জন শুনছেন')}', Icons.nightlight_round, const Color(0xFF008C95)),
      _room(context, 'BANGLA ADDDA', '21 ${t('listening','জন শুনছেন')}', Icons.forum, const Color(0xFFB35C35)),
      const SizedBox(height: 18),
      _heading(t('What’s happening', 'নতুন আপডেট')),
      Card(color: panel, child: ListTile(
        leading: const CircleAvatar(backgroundColor: Color(0xFF51416D), child: Icon(Icons.campaign, color: gold)),
        title: Text(t('Welcome to SF SOCIAL', 'SF SOCIAL-এ স্বাগতম')),
        subtitle: Text(t('Your community space is ready to explore.', 'তোমার কমিউনিটি ঘুরে দেখো।')),
      )),
      const Padding(
        padding: EdgeInsets.only(top: 16),
        child: Text('EARLY PREVIEW • LIVE VOICE SERVER NOT CONNECTED', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 10)),
      ),
    ],
  );
  Widget _heading(String s) => Text(s, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold));
  Widget _room(BuildContext context, String name, String count, IconData icon, Color color) => Card(
    color: panel,
    child: ListTile(
      leading: CircleAvatar(backgroundColor: color.withOpacity(.2), child: Icon(icon, color: color)),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(count, style: const TextStyle(color: muted)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: gold),
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VoiceRoomPage(roomName: name))),
    ),
  );
}

class VoiceClubPage extends StatelessWidget {
  final String Function(String, String) t;
  const VoiceClubPage({super.key, required this.t});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Text(t('Voice Club', 'ভয়েস ক্লাব'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
    const SizedBox(height: 6),
    Text(t('Find a room and join the conversation.', 'রুমে যোগ দিয়ে আড্ডা দাও।'), style: const TextStyle(color: muted)),
    const SizedBox(height: 18),
    FilledButton.icon(
      style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: Colors.black, padding: const EdgeInsets.symmetric(vertical: 14)),
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const VoiceRoomPage(roomName: 'MY NEW ROOM'))),
      icon: const Icon(Icons.add),
      label: Text(t('Create a Voice Room', 'ভয়েস রুম তৈরি করো')),
    ),
    const SizedBox(height: 16),
    for (final room in ['SF FRIENDS ZONE', 'NIGHT TALK', 'BANGLA ADDDA', 'MUSIC LOUNGE'])
      Card(color: panel, child: ListTile(
        leading: const CircleAvatar(backgroundColor: Color(0xFF332B4C), child: Icon(Icons.graphic_eq, color: gold)),
        title: Text(room),
        subtitle: Text(t('Open room • Demo preview', 'ওপেন রুম • ডেমো প্রিভিউ')),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => VoiceRoomPage(roomName: room))),
      )),
    const SizedBox(height: 12),
    const Text('Demo interface only. Real-time audio requires a voice server.', style: TextStyle(color: muted, fontSize: 11), textAlign: TextAlign.center),
  ]);
}

class VoiceRoomPage extends StatefulWidget {
  final String roomName;
  const VoiceRoomPage({super.key, required this.roomName});
  @override
  State<VoiceRoomPage> createState() => _VoiceRoomPageState();
}
class _VoiceRoomPageState extends State<VoiceRoomPage> {
  bool mic = false, speaker = true, following = false;
  final seats = const ['Host', 'Admin', 'Guest', 'Guest', 'Guest', 'Guest', 'Guest', 'Guest'];
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.roomName, style: const TextStyle(fontSize: 16)), actions: [
      IconButton(onPressed: () => _notice(context, 'Room sharing will be added with backend.'), icon: const Icon(Icons.share_outlined)),
    ]),
    body: Column(children: [
      Container(
        margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(colors: [Color(0xFF33234C), Color(0xFF172B3A)]),
        ),
        child: Row(children: [
          const Icon(Icons.graphic_eq, size: 38, color: gold),
          const SizedBox(width: 12),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('VOICE ROOM', style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
            Text('Friendly talks • Be respectful', style: TextStyle(color: Colors.white70, fontSize: 12)),
          ])),
          IconButton(onPressed: () => setState(() => following = !following), icon: Icon(following ? Icons.favorite : Icons.favorite_border, color: gold)),
        ]),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
          Text('VOICE SEATS', style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
          Text('8 SEATS • DEMO', style: TextStyle(color: muted, fontSize: 11)),
        ]),
      ),
      Expanded(
        child: GridView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          itemCount: 8,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 18, crossAxisSpacing: 10, childAspectRatio: .8),
          itemBuilder: (context, i) => Column(children: [
            Stack(children: [
              CircleAvatar(
                radius: 29,
                backgroundColor: i == 0 ? const Color(0xFF6D4C9A) : panel,
                child: Icon(i == 0 ? Icons.workspace_premium : Icons.person, color: i == 0 ? gold : Colors.white70, size: 28),
              ),
              if (i == 0) const Positioned(right: 0, bottom: 0, child: Icon(Icons.verified, color: gold, size: 16)),
            ]),
            const SizedBox(height: 6),
            Text(seats[i], style: const TextStyle(fontSize: 11), overflow: TextOverflow.ellipsis),
            Text(i == 0 ? 'Host' : 'Seat ${i+1}', style: const TextStyle(color: muted, fontSize: 9)),
          ]),
        ),
      ),
      Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18)),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _control(Icons.mic, mic ? 'Mic on' : 'Mic off', mic, () => setState(() => mic = !mic)),
          _control(Icons.volume_up, speaker ? 'Speaker' : 'Muted', speaker, () => setState(() => speaker = !speaker)),
          _control(Icons.chat_bubble_outline, 'Chat', false, () => _notice(context, 'Room chat UI is in the Chat tab.')),
          _control(Icons.call_end, 'Leave', false, () => Navigator.pop(context), danger: true),
        ]),
      ),
      const Padding(padding: EdgeInsets.only(bottom: 8), child: Text('Mic controls are demo-only; no audio is transmitted.', style: TextStyle(color: muted, fontSize: 10))),
    ]),
  );
  Widget _control(IconData icon, String label, bool active, VoidCallback tap, {bool danger = false}) => InkWell(
    onTap: tap,
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      CircleAvatar(backgroundColor: danger ? Colors.red.withOpacity(.18) : (active ? gold.withOpacity(.2) : bg), child: Icon(icon, color: danger ? Colors.redAccent : (active ? gold : Colors.white70))),
      const SizedBox(height: 5), Text(label, style: const TextStyle(fontSize: 10, color: muted)),
    ]),
  );
}

class ChatPage extends StatelessWidget {
  final String Function(String, String) t;
  const ChatPage({super.key, required this.t});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Text(t('Messages', 'মেসেজ'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
    const SizedBox(height: 12),
    for (final item in [
      ['Rafi', 'Welcome to SF SOCIAL!', 'online'],
      ['Mitu', 'Let’s join a voice room.', '2m'],
      ['SF Community', 'Be kind and respect everyone.', '1h'],
    ])
      Card(color: panel, child: ListTile(
        leading: const CircleAvatar(backgroundColor: Color(0xFF3A3452), child: Icon(Icons.person, color: gold)),
        title: Text(item[0]), subtitle: Text(item[1]), trailing: Text(item[2], style: const TextStyle(color: muted, fontSize: 10)),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DemoConversation(name: item[0]))),
      )),
    const SizedBox(height: 12),
    const Text('Chat preview only. Sign-in and messaging backend will be connected next.', style: TextStyle(color: muted, fontSize: 11), textAlign: TextAlign.center),
  ]);
}

class DemoConversation extends StatefulWidget {
  final String name;
  const DemoConversation({super.key, required this.name});
  @override
  State<DemoConversation> createState() => _DemoConversationState();
}
class _DemoConversationState extends State<DemoConversation> {
  final controller = TextEditingController();
  final messages = <String>['Hi! Welcome to SF SOCIAL.'];
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.name)),
    body: Column(children: [
      Expanded(child: ListView(padding: const EdgeInsets.all(16), children: messages.map((m) => Align(
        alignment: Alignment.centerLeft,
        child: Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(14)), child: Text(m)),
      )).toList())),
      SafeArea(child: Padding(padding: const EdgeInsets.all(10), child: Row(children: [
        Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Write a message...', filled: true, fillColor: panel, border: OutlineInputBorder()))),
        IconButton(onPressed: () { if (controller.text.trim().isNotEmpty) setState(() { messages.add(controller.text.trim()); controller.clear(); }); }, icon: const Icon(Icons.send, color: gold)),
      ]))),
    ]),
  );
}

class ProfilePage extends StatelessWidget {
  final String Function(String, String) t;
  const ProfilePage({super.key, required this.t});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const SizedBox(height: 20),
    const Center(child: CircleAvatar(radius: 48, backgroundColor: Color(0xFF403052), child: Icon(Icons.person, size: 52, color: gold))),
    const SizedBox(height: 12),
    const Center(child: Text('SF SOCIAL USER', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
    const Center(child: Text('ID: SF100001', style: TextStyle(color: muted))),
    const SizedBox(height: 24),
    for (final row in [
      [Icons.edit, t('Edit profile', 'প্রোফাইল এডিট')],
      [Icons.people_outline, t('Friends', 'বন্ধু')],
      [Icons.settings_outlined, t('Settings', 'সেটিংস')],
      [Icons.help_outline, t('Help & support', 'সাহায্য')],
    ])
      Card(color: panel, child: ListTile(leading: Icon(row[0] as IconData, color: gold), title: Text(row[1] as String), trailing: const Icon(Icons.chevron_right), onTap: () => _notice(context, 'This feature will be connected in the next version.'))),
    const SizedBox(height: 14),
    const Text('Profile is a local preview. Accounts are not connected yet.', textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 11)),
  ]);
}

void _notice(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
