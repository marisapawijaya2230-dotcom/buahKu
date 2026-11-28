import 'package:flutter/material.dart';

void main() {
  runApp(const BuahKu());
}

// Aplikasi utama
class BuahKu extends StatelessWidget {
  const BuahKu({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BuahKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        useMaterial3: true,
      ),
      home: const DataBuah(),
    );
  }
}

// Halaman Data Buah
class DataBuah extends StatefulWidget {
  const DataBuah({super.key});

  @override
  State<DataBuah> createState() => _DataBuahState();
}

class _DataBuahState extends State<DataBuah> {
  final _formKey = GlobalKey<FormState>();

  // Menyimpan data buah
  final List<Buah> daftarBuah = [];

  // Controller
  final TextEditingController ctrlNama = TextEditingController();
  final TextEditingController ctrlKondisi = TextEditingController();
  final TextEditingController ctrlWarna = TextEditingController();
  final TextEditingController ctrlAsal = TextEditingController();
  final TextEditingController ctrlHarga = TextEditingController();

  @override
  void dispose() {
    ctrlNama.dispose();
    ctrlKondisi.dispose();
    ctrlWarna.dispose();
    ctrlAsal.dispose();
    ctrlHarga.dispose();
    super.dispose();
  }

  // Membersihkan form
  void resetForm() {
    ctrlNama.clear();
    ctrlKondisi.clear();
    ctrlWarna.clear();
    ctrlAsal.clear();
    ctrlHarga.clear();
  }

  // Membuat form tambah dan edit
  void tampilForm(int? index) {
    resetForm();

    // Jika index ada, berarti edit
    if (index != null) {
      final buah = daftarBuah[index];

      ctrlNama.text = buah.nama;
      ctrlKondisi.text = buah.kondisi;
      ctrlWarna.text = buah.warna;
      ctrlAsal.text = buah.asal;
      ctrlHarga.text = buah.harga;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            index == null ? 'Tambah Buah' : 'Edit Buah',
          ),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Nama Buah
                  TextFormField(
                    controller: ctrlNama,
                    decoration: const InputDecoration(
                      labelText: 'Nama Buah',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama buah harus diisi';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 12),

                  // Kondisi Buah
                  TextFormField(
                    controller: ctrlKondisi,
                    decoration: const InputDecoration(
                      labelText: 'Kondisi Buah',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Warna Buah
                  TextFormField(
                    controller: ctrlWarna,
                    decoration: const InputDecoration(
                      labelText: 'Warna Buah',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Asal Buah
                  TextFormField(
                    controller: ctrlAsal,
                    decoration: const InputDecoration(
                      labelText: 'Asal Buah',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Harga Buah
                  TextFormField(
                    controller: ctrlHarga,
                    decoration: const InputDecoration(
                      labelText: 'Harga Buah',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
          ),

          actions: [
            // Tombol Batal
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Batal'),
            ),

            // Tombol Simpan
            ElevatedButton(
              onPressed: () {
                if (!_formKey.currentState!.validate()) {
                  return;
                }

                setState(() {
                  final buahBaru = Buah(
                    nama: ctrlNama.text,
                    kondisi: ctrlKondisi.text,
                    warna: ctrlWarna.text,
                    asal: ctrlAsal.text,
                    harga: ctrlHarga.text,
                  );

                  if (index == null) {
                    // Tambah data
                    daftarBuah.add(buahBaru);
                  } else {
                    // Edit data
                    daftarBuah[index] = buahBaru;
                  }
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  // Menghapus data buah
  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Data'),
          content: const Text(
            'Apakah kamu yakin ingin menghapus buah ini?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  daftarBuah.removeAt(index);
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Judul aplikasi
      appBar: AppBar(
  backgroundColor: Colors.green,
  foregroundColor: Colors.white,
  title: Row(
    children: [
      const Icon(
        Icons.local_florist,
        size: 30,
      ),
      const SizedBox(width: 10),
      const Text(
        'BuahKu',
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
),

      // Menampilkan data buah
      body: daftarBuah.isEmpty
          ? const Center(
              child: Text('Belum ada data buah'),
            )
          : ListView.builder(
              itemCount: daftarBuah.length,
              itemBuilder: (context, index) {
                final buah = daftarBuah[index];

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: Padding(
                    padding: const EdgeInsets.all(12),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Colors.green,
                              child: Icon(
                                Icons.local_florist,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(width: 10),

                            Expanded(
                              child: Text(
                                buah.nama,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),

                            // Tombol Edit
                            IconButton(
                              onPressed: () {
                                tampilForm(index);
                              },
                              icon: const Icon(
                                Icons.edit,
                                color: Colors.orange,
                              ),
                            ),

                            // Tombol Hapus
                            IconButton(
                              onPressed: () {
                                hapusData(index);
                              },
                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),

                        const Divider(),

                        Text('Kondisi: ${buah.kondisi}'),
                        Text('Warna: ${buah.warna}'),
                        Text('Asal: ${buah.asal}'),
                        Text('Harga: Rp${buah.harga}'),
                      ],
                    ),
                  ),
                );
              },
            ),

      // Tombol Tambah Buah
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          tampilForm(null);
        },
        label: const Text('Tambah Buah'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}

// Class Data Buah
class Buah {
  final String nama;
  final String kondisi;
  final String warna;
  final String asal;
  final String harga;

  Buah({
    required this.nama,
    required this.kondisi,
    required this.warna,
    required this.asal,
    required this.harga,
  });
}