import 'package:flutter/material.dart';
import 'package:flutter_kin_cake_kun_app/models/cake_shop.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

class CakeShopDetailUi extends StatefulWidget {
  final CakeShop? cakeShop;

  const CakeShopDetailUi({super.key, this.cakeShop});

  @override
  State<CakeShopDetailUi> createState() => _CakeShopDetailUiState();
}

class _CakeShopDetailUiState extends State<CakeShopDetailUi> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  Future<void> _launchWeb(String urlString) async {
    if (urlString == '-' || urlString.isEmpty) return;
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    double lat =
        double.tryParse(widget.cakeShop?.latitude ?? '13.736717') ?? 13.736717;
    double lng = double.tryParse(widget.cakeShop?.longitude ?? '100.523186') ??
        100.523186;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text(
          widget.cakeShop?.name ?? 'รายละเอียดร้าน',
          style: GoogleFonts.kanit(color: Colors.white),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      'assets/images/${widget.cakeShop?.image1 ?? ''}',
                      width: MediaQuery.of(context).size.width * 0.6,
                      height: 160,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                          width: MediaQuery.of(context).size.width * 0.6,
                          height: 160,
                          color: Colors.grey[200],
                          child: const Icon(Icons.image, color: Colors.grey)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'assets/images/${widget.cakeShop?.image2 ?? ''}',
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 120,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.4,
                                  height: 120,
                                  color: Colors.grey[200],
                                  child: const Icon(Icons.image,
                                      color: Colors.grey)),
                        ),
                      ),
                      const SizedBox(width: 15),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          'assets/images/${widget.cakeShop?.image3 ?? ''}',
                          width: MediaQuery.of(context).size.width * 0.4,
                          height: 120,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.4,
                                  height: 120,
                                  color: Colors.grey[200],
                                  child: const Icon(Icons.image,
                                      color: Colors.grey)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF9F5F6),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  _buildInfoRow(
                      icon: Icons.store,
                      color: Colors.grey.shade700,
                      text: widget.cakeShop?.name ?? '-'),
                  const SizedBox(height: 15),
                  _buildInfoRow(
                      icon: Icons.location_on,
                      color: Colors.grey.shade700,
                      text: widget.cakeShop?.address ?? '-'),
                  const SizedBox(height: 15),
                  _buildInfoRow(
                    icon: Icons.phone,
                    color: Colors.green,
                    text: widget.cakeShop?.phone ?? '-',
                    onTap: () {
                      if (widget.cakeShop?.phone != null &&
                          widget.cakeShop!.phone!.isNotEmpty) {
                        _makePhoneCall(widget.cakeShop!.phone!);
                      }
                    },
                  ),
                  const SizedBox(height: 15),
                  _buildInfoRow(
                    icon: FontAwesomeIcons.globe,
                    color: Colors.amber,
                    text: widget.cakeShop?.website ?? '-',
                    onTap: () {
                      _launchWeb(widget.cakeShop?.website ?? '');
                    },
                  ),
                  const SizedBox(height: 15),
                  _buildInfoRow(
                    icon: FontAwesomeIcons.facebook,
                    color: Colors.blue,
                    text: widget.cakeShop?.facebook ?? '-',
                    onTap: () {
                      _launchWeb(widget.cakeShop?.facebook ?? '');
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: SizedBox(
                  height: 250,
                  width: double.infinity,
                  child: FlutterMap(
                    options: MapOptions(
                      initialCenter: LatLng(lat, lng),
                      initialZoom: 15.0,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.example.app',
                      ),
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: LatLng(lat, lng),
                            width: 50,
                            height: 50,
                            child: const Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 45,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
      {required IconData icon,
      required Color color,
      required String text,
      VoidCallback? onTap}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  text,
                  style: GoogleFonts.kanit(fontSize: 14, color: Colors.black87),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
