CREATE DATABASE IF NOT EXISTS kantin_digital
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE kantin_digital;

CREATE TABLE IF NOT EXISTS menu (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    kategori ENUM('Makanan','Minuman','Camilan') NOT NULL DEFAULT 'Makanan',
    harga INT UNSIGNED NOT NULL,
    stok INT UNSIGNED NOT NULL DEFAULT 0,
    dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS pesanan (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nama_pemesan VARCHAR(100) NOT NULL,
    menu_id INT NOT NULL,
    jumlah INT UNSIGNED NOT NULL,
    total_harga INT UNSIGNED NOT NULL,
    status ENUM('Menunggu','Diproses','Selesai','Dibatalkan') NOT NULL DEFAULT 'Menunggu',
    waktu_pesan TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pesanan_menu FOREIGN KEY (menu_id) REFERENCES menu(id)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO menu (nama, kategori, harga, stok) VALUES
('Nasi Goreng', 'Makanan', 15000, 20),
('Ayam Geprek', 'Makanan', 18000, 15),
('Mie Goreng', 'Makanan', 12000, 18),
('Es Teh Manis', 'Minuman', 5000, 30),
('Jus Jeruk', 'Minuman', 8000, 12),
('Kentang Goreng', 'Camilan', 10000, 10);
