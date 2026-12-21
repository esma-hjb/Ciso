# Küçük Kernel Projesi

C ve Assembly ile sıfırdan yazılan, 32 bit, eğitim amaçlı bir işletim sistemi çekirdeğidir.
GRUB ile açılır ve QEMU adlı sanal bilgisayarda çalışır.

**Hedef:** Ekrana yazan, klavyeyi okuyan ve `help`, `clear`, `echo` komutlarını çalıştıran küçük bir kabuk.

**Gerekenler:** Windows 10 veya 11, internet bağlantısı, yönetici izni.

## Adım 1: Ubuntu'yu kur

1. Başlat menüsüne `PowerShell` yaz.
2. Sağ tıkla, **Yönetici olarak çalıştır**'ı seç.
3. Şu komutu yapıştır ve Enter'a bas:

   ```powershell
   wsl --install -d Ubuntu
   ```

4. Bilgisayarı yeniden başlat.
5. Başlat menüsünden **Ubuntu**'yu aç.
6. Kullanıcı adı ve şifre belirle. Şifre yazarken ekranda karakter görünmez, yazmaya devam et.

Kaynak: https://learn.microsoft.com/windows/wsl/install

**Sonraki bütün komutlar Ubuntu penceresine yazılır.**

## Adım 2: Projeyi indir

```bash
sudo apt update
sudo apt install -y git
git clone https://github.com/esma-hjb/Ciso.git
cd Ciso
```

## Adım 3: Araçları kur

```bash
bash setup.sh
```

Araçlar Ubuntu'nun resmi paket depolarından iner.

| Paket | Ne işe yarar |
|---|---|
| build-essential | gcc, as, ld, make |
| gcc-multilib | 32 bit derleme desteği |
| grub-common, grub-pc-bin | GRUB ve grub-mkrescue |
| xorriso, mtools | ISO dosyası üretimi |
| qemu-system-x86 | Sanal bilgisayar |
| git | Sürüm takibi |

## Adım 4: Derle

```bash
make
```

Kernel derlenir ve açılabilir bir ISO dosyası oluşur.

## Adım 5: Çalıştır

```bash
make run
```

QEMU penceresi açılır. GRUB menüsünden kernel'i seç. Kapatmak için pencereyi kapat.

## Sorun çıkarsa

- `bash is not recognized`: Komutu PowerShell yerine Ubuntu'da yaz.
- `No such file or directory`: `ls` ile doğru klasörde olduğunu kontrol et.
- `$'\r': command not found`: `sed -i 's/\r$//' setup.sh` yaz, sonra `bash setup.sh` komutunu tekrarla.