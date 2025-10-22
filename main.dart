import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rename the Organization',
      home: AnnouncementScreen(),
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
    );
  }
}

class AnnouncementScreen extends StatefulWidget {
  @override
  _AnnouncementScreenState createState() => _AnnouncementScreenState();
}

class _AnnouncementScreenState extends State<AnnouncementScreen> {
  final List<String> _submittedIdeas = <String>[];

  void _openSubmitIdeaSheet() {
    final TextEditingController ideaController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
      ),
      builder: (BuildContext sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 20,
            top: 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                'Submit an idea',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: ideaController,
                maxLines: 6,
                textInputAction: TextInputAction.newline,
                decoration: InputDecoration(
                  labelText: 'Your idea',
                  hintText: 'Share your clever, bold, or inspiring name...',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  TextButton(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                    },
                    child: Text('Cancel'),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      final String ideaText = ideaController.text.trim();
                      if (ideaText.isEmpty) {
                        return;
                      }
                      setState(() {
                        _submittedIdeas.add(ideaText);
                      });
                      Navigator.of(sheetContext).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Thanks! Your idea was submitted.'),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      primary: Colors.lightBlueAccent,
                      onPrimary: Colors.white,
                    ),
                    child: Text('Submit idea'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                "It's time to rename our organization!",
                textAlign: TextAlign.left,
                style: GoogleFonts.pacifico(
                  fontSize: 36.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 16.0),
              Text(
                "As the remit of STEP evolves and as new teams join our ranks, it's time for a new name that captures the entirety of who we are and what we do together. So, we’re turning to you for help.",
                style: TextStyle(
                  fontSize: 16.0,
                  height: 1.4,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 12.0),
              Text(
                'We’re launching a competition to find a fresh, creative name that reflects our expanded mission and team spirit. Bring your best ideas — clever, bold, or inspiring — and let’s keep building this team together.',
                style: TextStyle(
                  fontSize: 16.0,
                  height: 1.4,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 16.0),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                ),
                padding: EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Icon(Icons.calendar_today, color: Colors.lightBlueAccent),
                        SizedBox(width: 8.0),
                        Text(
                          'Submit ideas: October 20–30',
                          style: TextStyle(
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.0),
                    Row(
                      children: <Widget>[
                        Icon(Icons.refresh, color: Colors.lightBlueAccent),
                        SizedBox(width: 8.0),
                        Expanded(
                          child: Text(
                            'No limit — submit as many times as you’d like.',
                            style: TextStyle(fontSize: 14.0, color: Colors.black87),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.0),
                    Row(
                      children: <Widget>[
                        Icon(Icons.emoji_events, color: Colors.lightBlueAccent),
                        SizedBox(width: 8.0),
                        Expanded(
                          child: Text(
                            'New name unveiled at our Town Hall on December 9th with a surprise for the winner.',
                            style: TextStyle(fontSize: 14.0, color: Colors.black87),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24.0),
              SizedBox(
                height: 54.0,
                child: ElevatedButton.icon(
                  icon: Icon(Icons.lightbulb_outline),
                  label: Text(
                    'Submit an idea',
                    style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    primary: Colors.white,
                    onPrimary: Colors.lightBlueAccent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  onPressed: _openSubmitIdeaSheet,
                ),
              ),
              if (_submittedIdeas.isNotEmpty) ...<Widget>[
                SizedBox(height: 12.0),
                Text(
                  'Ideas submitted in this session: ${_submittedIdeas.length}',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
