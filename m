From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] perlPackages: remove with lib in meta
Date: Tue, 07 Jan 2025 17:59:23 +0000
Message-ID: <371870.patch.c281d764ecf8@nixpkgs.nixlore.dev>
In-Reply-To: <371870@nixpkgs.nixlore.dev>
References: <371870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371870/commits/c281d764ecf85b8c3d3842c0801eb9a867e1ec11
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/top-level/perl-packages.nix | 388 +++++++++++++++----------------
 1 file changed, 194 insertions(+), 194 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 94923ff13f68..e88f615baca3 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -228,7 +228,7 @@ with self; {
     meta = {
       description = "Perl extension for getting the Longest Common Sub-Sequence";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -309,7 +309,7 @@ with self; {
       homepage = "https://metacpan.org/pod/Alien::FFI";
       description = "Build and make available libffi";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -492,7 +492,7 @@ with self; {
       description = "RSA public-key cryptosystem, using Math::BigInt";
       homepage = "https://github.com/danaj/Alt-Crypt-RSA-BigInt";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -877,7 +877,7 @@ with self; {
       description = "Fast CPAN module installer";
       homepage = "https://github.com/skaji/cpm";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
       mainProgram = "cpm";
     };
   };
@@ -893,7 +893,7 @@ with self; {
       description = "Write object oriented scripts with ease";
       homepage = "https://github.com/jhthorsen/applify";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -1062,7 +1062,7 @@ with self; {
       homepage = "https://metacpan.org/pod/Archive::Libarchive";
       description = "Modern Perl bindings to libarchive";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -1079,7 +1079,7 @@ with self; {
       homepage = "https://metacpan.org/pod/Archive::Libarchive::Extract";
       description = "Archive extracting mechanism (using libarchive)";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -1096,7 +1096,7 @@ with self; {
       homepage = "https://metacpan.org/pod/Archive::Libarchive::Peek";
       description = "Peek into archives without extracting them";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -1438,7 +1438,7 @@ with self; {
       description = "OATH One Time Passwords";
       homepage = "https://github.com/oalders/authen-oath";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -1497,7 +1497,7 @@ with self; {
     meta = {
       description = "Stringprep Profile for User Names and Passwords (RFC 4013)";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -1514,7 +1514,7 @@ with self; {
       description = "Salted Challenge Response Authentication Mechanism (RFC 5802)";
       homepage = "https://github.com/dagolden/Authen-SCRAM";
       license = with lib.licenses; [ asl20 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -1963,7 +1963,7 @@ with self; {
     meta = {
       description = "BSD process resource limit and priority functions";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -2099,7 +2099,7 @@ with self; {
     meta = {
       description = "Perl extension to generate cryptographically-secure random bytes";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -2113,7 +2113,7 @@ with self; {
     meta = {
       description = "Tiny Perl extension to generate cryptographically-secure random bytes";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -2261,7 +2261,7 @@ with self; {
     meta = {
       description = "Sanity-check calling context";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -3090,7 +3090,7 @@ with self; {
     meta = {
       description = "Get the CDDB info for an audio cd";
       license = with lib.licenses; [ artistic1 ];
-      maintainers = [ maintainers.endgame ];
+      maintainers = [ lib.maintainers.endgame ];
       mainProgram = "cddb.pl";
     };
   };
@@ -3345,7 +3345,7 @@ with self; {
       description = "Communicate with a smart card using PC/SC";
       homepage = "https://pcsc-perl.apdu.fr/";
       license = with lib.licenses; [ gpl2Plus ];
-      maintainers = with maintainers; [ abbradar anthonyroussel ];
+      maintainers = with lib.maintainers; [ abbradar anthonyroussel ];
     };
   };
 
@@ -3373,7 +3373,7 @@ with self; {
       description = "Alias for __PACKAGE__";
       homepage = "https://metacpan.org/pod/CLASS";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -3570,7 +3570,7 @@ with self; {
     meta = {
       description = "Base class for hierarchally ordered objects";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -4083,7 +4083,7 @@ with self; {
       description = "Run external commands and Perl code refs";
       homepage = "https://github.com/skaji/Command-Runner";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -4338,7 +4338,7 @@ with self; {
       description = "Module for reading .ini-style configuration files";
       homepage = "https://metacpan.org/release/Config-IniFiles";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -4523,7 +4523,7 @@ with self; {
     meta = {
       description = "Convert binary octets into ASCII armoured messages";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -4551,7 +4551,7 @@ with self; {
     meta = {
       description = "Encoding and decoding of base32 strings";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -4777,7 +4777,7 @@ with self; {
       description = "Create a minimal mirror of CPAN";
       homepage = "https://github.com/rjbs/CPAN-Mini";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
       mainProgram = "minicpan";
     };
   };
@@ -4809,7 +4809,7 @@ with self; {
       description = "Search packages in 02packages.details.txt";
       homepage = "https://github.com/skaji/CPAN-02Packages-Search";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -4980,7 +4980,7 @@ with self; {
     meta = {
       description = "CAST5 block cipher in pure Perl";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5039,7 +5039,7 @@ with self; {
     meta = {
       description = "Triple-DES EDE encryption/decryption";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5084,7 +5084,7 @@ with self; {
     meta = {
       description = "DSA Signatures and Key Generation";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5127,7 +5127,7 @@ with self; {
     meta = {
       description = "Conversion utilities for encryption applications";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5148,7 +5148,7 @@ with self; {
       description = "Secure memorable password generator";
       homepage = "http://www.bartb.ie/hsxkpasswd";
       license = with lib.licenses; [ bsd2 ];
-      maintainers = [ maintainers.dannixon ];
+      maintainers = [ lib.maintainers.dannixon ];
       mainProgram = "hsxkpasswd";
     };
     # Two tests fail as a result of https://github.com/bbusschots/hsxkpasswd/issues/42
@@ -5267,7 +5267,7 @@ with self; {
       description = "Provide strong randomness for seeding";
       homepage = "https://github.com/danaj/Crypt-Random-Seed";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5353,7 +5353,7 @@ with self; {
       description = "Perl extension for the RIPEMD-160 Hash function";
       homepage = "https://wiki.github.com/toddr/Crypt-RIPEMD160";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5408,7 +5408,7 @@ with self; {
     meta = {
       description = "Provide non blocking randomness";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5425,7 +5425,7 @@ with self; {
       description = "Scrypt password based key derivation function";
       homepage = "https://github.com/DCIT/perl-Crypt-ScryptKDF";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5455,7 +5455,7 @@ with self; {
       description = "Perl bindings for libsodium (NaCL)";
       homepage = "https://metacpan.org/release/Crypt-Sodium";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5469,7 +5469,7 @@ with self; {
     meta = {
       description = "Twofish Encryption Algorithm";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5497,7 +5497,7 @@ with self; {
       description = "Pure-Perl OpenPGP implementation";
       homepage = "https://github.com/btrott/Crypt-OpenPGP";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
       mainProgram = "pgplet";
     };
   };
@@ -5598,7 +5598,7 @@ with self; {
       description = "Perl extension to OpenSSL's X509 API";
       homepage = "https://github.com/dsully/perl-crypt-openssl-x509";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5615,7 +5615,7 @@ with self; {
       description = "PBKDF2 password hash algorithm";
       homepage = "https://metacpan.org/release/Crypt-PBKDF2";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5632,7 +5632,7 @@ with self; {
     meta = {
       description = "Cryptography in pure Perl";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -5650,7 +5650,7 @@ with self; {
     meta = {
       description = "Minimal Ed25519 bindings";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.thoughtpolice ];
+      maintainers = [ lib.maintainers.thoughtpolice ];
     };
   };
 
@@ -5979,7 +5979,7 @@ with self; {
       description = "Hexadecial Dumper";
       homepage = "https://github.com/neilb/Data-HexDump";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ ];
+      maintainers = with lib.maintainers; [ ];
       mainProgram = "hexdump";
     };
   };
@@ -6066,7 +6066,7 @@ with self; {
       description = "Grep-like program for searching source code";
       homepage = "https://github.com/msgpack/msgpack-perl";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
       broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/staging-next/perl534Packages.DataMessagePack.x86_64-darwin
     };
   };
@@ -6316,7 +6316,7 @@ with self; {
       description = "Universally Unique Lexicographically Sortable Identifier";
       homepage = "https://metacpan.org/release/Data-ULID";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -7089,7 +7089,7 @@ with self; {
     meta = {
       description = "Handle hardware MAC Addresses (EUI-48 and EUI-64)";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -7106,7 +7106,7 @@ with self; {
     meta = {
       description = "Resolve an Organizationally Unique Identifier";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -7194,7 +7194,7 @@ with self; {
       description = "MariaDB and MySQL driver for the Perl5 Database Interface (DBI)";
       homepage = "https://github.com/gooddata/DBD-MariaDB";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -7397,7 +7397,7 @@ with self; {
       description = "Create a temporary database from a DBIx::Class::Schema";
       homepage = "https://metacpan.org/pod/DBICx::TestDatabase";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -7462,7 +7462,7 @@ with self; {
       description = "Automatically set and update fields";
       homepage = "https://metacpan.org/pod/DBIx::Class::DynamicDefault";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -7509,7 +7509,7 @@ with self; {
       description = "Inflators to serialize data structures for DBIx::Class";
       homepage = "https://metacpan.org/release/DBIx-Class-InflateColumn-Serializer";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -7639,7 +7639,7 @@ with self; {
     meta = {
       description = "Read/write buffer class";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -7925,7 +7925,7 @@ with self; {
     meta = {
       description = "Perl interface to the MD2 Algorithm";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -7993,7 +7993,7 @@ with self; {
       description = "Perl extension for SHA-3";
       homepage = "https://metacpan.org/release/Digest-SHA3";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
       mainProgram = "sha3sum";
     };
   };
@@ -8645,7 +8645,7 @@ with self; {
       homepage = "https://www.matijs.net/software/msgconv/";
       description = ".MSG to mbox converter";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ peterhoeg ];
+      maintainers = with lib.maintainers; [ peterhoeg ];
       mainProgram = "msgconvert";
     };
   };
@@ -8701,7 +8701,7 @@ with self; {
       description = "More casual approach to creating and sending Email:: emails";
       homepage = "https://github.com/rjbs/Email-Stuffer";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -8761,7 +8761,7 @@ with self; {
       description = "High speed Base32 encoding using GMP with BigInt and MD5 support";
       homepage = "https://metacpan.org/release/Encode-Base32-GMP";
       license = with lib.licenses; [ mit ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -9006,11 +9006,11 @@ with self; {
       hash = "sha256-VaUsIz4troYRP58Zs09hftz8hBb5vs5nEme9GBGxIRE=";
     };
     outputs = [ "out" ];
-    meta = with lib; {
+    meta = {
       description = "Simplified safe evaluation of Perl code";
       homepage = "https://github.com/mkende/perl-eval-safe";
-      license = licenses.mit;
-      maintainers = with maintainers; [ figsoda ];
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ figsoda ];
     };
   };
 
@@ -9495,7 +9495,7 @@ with self; {
       homepage = "https://metacpan.org/pod/FFI::C";
       description = "C data types for FFI";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -9543,7 +9543,7 @@ with self; {
       homepage = "https://metacpan.org/pod/FFI::C::Stat";
       description = "Object-oriented FFI interface to native stat and lstat";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -9560,7 +9560,7 @@ with self; {
       homepage = "https://pl.atypus.org";
       description = "Write Perl bindings to non-Perl libraries with FFI. No XS required";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -9577,7 +9577,7 @@ with self; {
       homepage = "https://metacpan.org/pod/FFI::Platypus::Type::PtrObject";
       description = "Platypus custom type for an object wrapped around an opaque pointer";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -9594,7 +9594,7 @@ with self; {
       homepage = "https://metacpan.org/pod/FFI::Platypus::Type::Enum";
       description = "Custom platypus type for dealing with C enumerated types";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -9890,7 +9890,7 @@ with self; {
     meta = {
       description = "Simple filename and pathname matching";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -9904,7 +9904,7 @@ with self; {
     meta = {
       description = "File locking with fcntl(2)";
       license = with lib.licenses; [ artistic1 ];
-      maintainers = with maintainers; [ das_j ];
+      maintainers = with lib.maintainers; [ das_j ];
     };
   };
 
@@ -9918,7 +9918,7 @@ with self; {
     meta = {
       description = "Find matches to a pattern in a series of files and related functions";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -9934,7 +9934,7 @@ with self; {
       description = "FileHandle which supports multi-byte unget";
       homepage = "https://github.com/coppit/filehandle-unget";
       license = with lib.licenses; [ gpl2Only ];
-      maintainers = with maintainers; [ romildo ];
+      maintainers = with lib.maintainers; [ romildo ];
     };
   };
 
@@ -10161,7 +10161,7 @@ with self; {
     meta = {
       description = "Pid File Manipulation";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -10248,7 +10248,7 @@ with self; {
       homepage = "https://metacpan.org/pod/File::ShareDir::Dist";
       description = "Locate per-dist shared files";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -10359,7 +10359,7 @@ with self; {
     meta = {
       description = "Perl extension for reading from continously updated files";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -10374,7 +10374,7 @@ with self; {
       description = "Update file access and modification times, optionally creating files if needed";
       homepage = "https://github.com/neilb/File-Touch";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -10432,7 +10432,7 @@ with self; {
       description = "Cross-platform way to get system-wide & user private temporary directory";
       homepage = "https://metacpan.org/release/File-Util-Tempdir";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -10651,7 +10651,7 @@ with self; {
     meta = {
       description = "Deferred subroutine syntax for futures";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -10668,7 +10668,7 @@ with self; {
     meta = {
       description = "Future-returning IO methods";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -10811,7 +10811,7 @@ with self; {
     meta = {
       description = "Interpolates script options from files into @ARGV or another array";
       license = with lib.licenses; [ artistic1 ];
-      maintainers = [ maintainers.pSub ];
+      maintainers = [ lib.maintainers.pSub ];
     };
   };
 
@@ -10868,7 +10868,7 @@ with self; {
     meta = {
       description = "This is the Git.pm, plus the other files in the perl/Git directory, from github's git/git";
       license = with lib.licenses; [ gpl2Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -10886,7 +10886,7 @@ with self; {
     meta = {
       description = "Create fixup commits for topic branches";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.DamienCassou ];
+      maintainers = [ lib.maintainers.DamienCassou ];
       mainProgram = "git-autofixup";
     };
   };
@@ -11224,7 +11224,7 @@ with self; {
       description = "Search mailboxes for mail matching a regular expression";
       homepage = "https://github.com/coppit/grepmail";
       license = with lib.licenses; [ gpl2Only ];
-      maintainers = with maintainers; [ romildo ];
+      maintainers = with lib.maintainers; [ romildo ];
     };
   };
 
@@ -11255,7 +11255,7 @@ with self; {
     meta = {
       description = "Perl extension providing access to the GSSAPIv2 library";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -12494,7 +12494,7 @@ with self; {
       description = "Cache HTTP::Tiny responses";
       homepage = "https://metacpan.org/release/HTTP-Tiny-Cache";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -12570,7 +12570,7 @@ with self; {
     meta = {
       description = "Generate QR Code with Imager using libqrencode";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -12776,7 +12776,7 @@ with self; {
     meta = {
       description = "Use SSL/TLS with IO::Async";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -13269,7 +13269,7 @@ with self; {
       description = "Common utilities for IRC-related tasks";
       homepage = "https://metacpan.org/release/IRC-Utils";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -13520,7 +13520,7 @@ with self; {
       description = "Validate data against a JSON schema";
       homepage = "https://github.com/mojolicious/json-validator";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -13642,7 +13642,7 @@ with self; {
       description = "Transforms TeX and LaTeX into XML/HTML/MathML";
       homepage = "https://dlmf.nist.gov/LaTeXML/";
       license = with lib.licenses; [ publicDomain ];
-      maintainers = with maintainers; [ xworld21 ];
+      maintainers = with lib.maintainers; [ xworld21 ];
       mainProgram = "latexmlc";
     };
   };
@@ -14026,7 +14026,7 @@ with self; {
       description = "Embed / expand oEmbed resources and other URL / links";
       homepage = "https://github.com/jhthorsen/linkembedder";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -14042,7 +14042,7 @@ with self; {
     meta = {
       description = "Perl extension for reading and setting Access Control Lists for files by libacl linux library";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -14550,7 +14550,7 @@ with self; {
       description = "Perl module to rotate logfiles";
       homepage = "https://metacpan.org/dist/Logfile-Rotate";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -14565,7 +14565,7 @@ with self; {
       description = "Lightweight, flexible logging framework";
       homepage = "https://metacpan.org/release/Log-ger";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -15038,7 +15038,7 @@ with self; {
       description = "Fast and simple mbox folder reader";
       homepage = "https://github.com/coppit/mail-mbox-messageparser";
       license = with lib.licenses; [ gpl2Only ];
-      maintainers = with maintainers; [ romildo ];
+      maintainers = with lib.maintainers; [ romildo ];
     };
   };
 
@@ -15145,7 +15145,7 @@ with self; {
       description = "Simple platform independent mailer";
       homepage = "https://github.com/neilb/Mail-Sendmail";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -15254,7 +15254,7 @@ with self; {
       homepage = "https://github.com/Grinnz/Math-Calc-Parser";
       broken = true;
       license = with lib.licenses; [ artistic2 ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -15387,7 +15387,7 @@ with self; {
       description = "Perl interface to the GMP integer functions";
       homepage = "https://github.com/sisyphus/math-gmpz";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -15488,7 +15488,7 @@ with self; {
       description = "Utilities related to prime numbers, including fast sieves and factoring";
       homepage = "https://github.com/danaj/Math-Prime-Util";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -15506,7 +15506,7 @@ with self; {
       description = "Utilities related to prime numbers, using GMP";
       homepage = "https://github.com/danaj/Math-Prime-Util-GMP";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -15522,7 +15522,7 @@ with self; {
     meta = {
       description = "Generate a provable prime number, in pure Perl";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -15774,7 +15774,7 @@ with self; {
     meta = {
       description = "Meta-programming API";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -15813,7 +15813,7 @@ with self; {
       description = "Comprehensive, DWIM-featured client to the MetaCPAN API";
       homepage = "https://github.com/metacpan/metacpan-client";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -15912,7 +15912,7 @@ with self; {
       description = "Deal with RFC 2047 encoded words (improved)";
       homepage = "https://metacpan.org/pod/MIME::EncWords";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -15986,7 +15986,7 @@ with self; {
       description = "High performance job queue for Perl";
       homepage = "https://github.com/mojolicious/minion";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16003,7 +16003,7 @@ with self; {
       homepage = "https://github.com/Difegue/Minion-Backend-Redis";
       description = "Redis backend for Minion job queue";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -16020,7 +16020,7 @@ with self; {
       description = "SQLite backend for Minion job queue";
       homepage = "https://github.com/Grinnz/Minion-Backend-SQLite";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16037,7 +16037,7 @@ with self; {
       description = "MySQL backend for the Minion job queue";
       homepage = "https://github.com/preaction/Minion-Backend-mysql";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16127,7 +16127,7 @@ with self; {
       description = "Parse cpmfile";
       homepage = "https://github.com/skaji/cpmfile";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -16441,7 +16441,7 @@ with self; {
       description = "Module::Install extension to include GitHub meta information in META.yml";
       homepage = "https://github.com/bingos/module-install-githubmeta";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16458,7 +16458,7 @@ with self; {
       description = "Module::Install extension to automatically convert POD to a README";
       homepage = "https://github.com/bingos/module-install-readmefrompod";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16475,7 +16475,7 @@ with self; {
       description = "Create README.mkdn from POD";
       homepage = "https://search.cpan.org/dist/Module-Install-ReadmeMarkdownFromPod";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16490,7 +16490,7 @@ with self; {
     meta = {
       description = "Automatically sets repository URL from svn/svk/Git checkout";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16731,7 +16731,7 @@ with self; {
       description = "Real-time web framework";
       homepage = "https://mojolicious.org";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = with maintainers; [ marcusramberg sgo thoughtpolice ];
+      maintainers = with lib.maintainers; [ marcusramberg sgo thoughtpolice ];
       mainProgram = "mojo";
     };
   };
@@ -16748,7 +16748,7 @@ with self; {
       description = "Compress and convert css, less, sass, javascript and coffeescript files";
       homepage = "https://github.com/jhthorsen/mojolicious-plugin-assetpack";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -16763,7 +16763,7 @@ with self; {
     meta = {
       description = "Globally Recognized Avatars for Mojolicious";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -16794,7 +16794,7 @@ with self; {
       description = "Mojolicious Plugin for send mail";
       homepage = "https://github.com/sharifulin/Mojolicious-Plugin-Mail";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16810,7 +16810,7 @@ with self; {
       description = "OpenAPI / Swagger plugin for Mojolicious";
       homepage = "https://github.com/jhthorsen/mojolicious-plugin-openapi";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16826,7 +16826,7 @@ with self; {
       description = "\"render_file\" helper for Mojolicious";
       homepage = "https://github.com/koorchik/Mojolicious-Plugin-RenderFile";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -16842,7 +16842,7 @@ with self; {
       description = "Mojolicious server status";
       homepage = "https://mojolicious.org";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.thoughtpolice ];
+      maintainers = [ lib.maintainers.thoughtpolice ];
     };
   };
 
@@ -16858,7 +16858,7 @@ with self; {
       description = "Plugin for enabling a Mojolicious app to log to syslog";
       homepage = "https://github.com/jhthorsen/mojolicious-plugin-syslog";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16875,7 +16875,7 @@ with self; {
       homepage = "https://github.com/Grinnz/Mojolicious-Plugin-TemplateToolkit";
       description = "Template Toolkit renderer plugin for Mojolicious";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -16891,7 +16891,7 @@ with self; {
       description = "Render exceptions as text in command line user agents";
       homepage = "https://github.com/marcusramberg/mojolicious-plugin-textexceptions";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16907,7 +16907,7 @@ with self; {
       description = "Mojolicious <3 Webpack";
       homepage = "https://github.com/jhthorsen/mojolicious-plugin-webpack";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16923,7 +16923,7 @@ with self; {
       description = "Redis driver based on Mojo::IOLoop";
       homepage = "https://github.com/jhthorsen/mojo-redis";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16939,7 +16939,7 @@ with self; {
     meta = {
       description = "SAML2 toolkit using the Mojo toolkit";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16956,7 +16956,7 @@ with self; {
       description = "Tiny Mojolicious wrapper for SQLite";
       homepage = "https://github.com/Grinnz/Mojo-SQLite";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16973,7 +16973,7 @@ with self; {
       description = "Mojolicious and Async MySQL/MariaDB";
       homepage = "https://github.com/jhthorsen/mojo-mysql";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -16990,7 +16990,7 @@ with self; {
       description = "(DISCOURAGED) Promises/A+ and flow-control helpers";
       homepage = "https://github.com/jberger/Mojo-IOLoop-Delay";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -17011,7 +17011,7 @@ with self; {
       description = "(DEPRECATED) run blocking functions asynchronously by forking";
       homepage = "https://github.com/jberger/Mojo-IOLoop-ForkCall";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -17028,7 +17028,7 @@ with self; {
       description = "JSON Web Token the Mojo way";
       homepage = "https://github.com/jberger/Mojo-JWT";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -17045,7 +17045,7 @@ with self; {
       description = "Mojolicious ♥ PostgreSQL";
       homepage = "https://mojolicious.org";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -17063,7 +17063,7 @@ with self; {
       description = "Caching, Non-blocking I/O HTTP, Local file and WebSocket user agent";
       homepage = "https://github.com/nicomen/mojo-useragent-cached";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -17457,7 +17457,7 @@ with self; {
       homepage = "https://metacpan.org/pod/Test::Archive::Libarchive";
       description = "Testing tools for Archive::Libarchive";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -18285,11 +18285,11 @@ with self; {
       hash = "sha256-hVnitkzZjZmrxmbt8qTIckyVNGEmFq8R9OsLvQ1CLaw=";
     };
     checkInputs = [ TestPod TestPodCoverage ];
-    meta = with lib; {
+    meta = {
       description = "Perl bindings to the msgpack C library";
       homepage = "https://github.com/jacquesg/p5-MsgPack-Raw";
-      license = with licenses; [ gpl1Plus /* or */ artistic1 ];
-      maintainers = with maintainers; [ figsoda ];
+      license = with lib.licenses; [ gpl1Plus /* or */ artistic1 ];
+      maintainers = with lib.maintainers; [ figsoda ];
     };
   };
 
@@ -18355,7 +18355,7 @@ with self; {
       description = "Generates a database upgrade instruction set";
       homepage = "https://github.com/estrabd/mysqldiff";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
       mainProgram = "mysqldiff";
     };
   };
@@ -18414,11 +18414,11 @@ with self; {
     ];
     # TODO: fix tests
     doCheck = false;
-    meta = with lib; {
+    meta = {
       description = "Perl bindings for Neovim";
       homepage = "https://github.com/jacquesg/p5-Neovim-Ext";
-      license = with licenses; [ gpl1Plus /* or */ artistic1 ];
-      maintainers = with maintainers; [ figsoda ];
+      license = with lib.licenses; [ gpl1Plus /* or */ artistic1 ];
+      maintainers = with lib.maintainers; [ figsoda ];
     };
   };
 
@@ -18432,7 +18432,7 @@ with self; {
     meta = {
       description = "Non-blocking system DNS resolver";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -18571,7 +18571,7 @@ with self; {
     meta = {
       description = "Use HTTP with IO::Async";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -18587,7 +18587,7 @@ with self; {
     meta = {
       description = "Serve HTTP with IO::Async";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.anoa ];
+      maintainers = [ lib.maintainers.anoa ];
     };
   };
 
@@ -18624,7 +18624,7 @@ with self; {
     meta = {
       description = "Use WebSockets with IO::Async";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -18654,7 +18654,7 @@ with self; {
     meta = {
       description = "Manipulate IPv4/IPv6 netblocks in CIDR notation";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.bjornfor ];
+      maintainers = [ lib.maintainers.bjornfor ];
     };
   };
 
@@ -18668,7 +18668,7 @@ with self; {
     meta = {
       description = "Perl extension for merging IPv4 or IPv6 CIDR addresses";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -18936,7 +18936,7 @@ with self; {
       description = "Perl extension for manipulating IPv4/IPv6 addresses";
       homepage = "https://metacpan.org/pod/Net::IP::Lite";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -19605,7 +19605,7 @@ with self; {
     meta = {
       description = "NTLM authentication module";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.pSub ];
+      maintainers = [ lib.maintainers.pSub ];
     };
   };
 
@@ -19663,7 +19663,7 @@ with self; {
     meta = {
       description = "Simple syntax for lexical field-based objects";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -19735,7 +19735,7 @@ with self; {
       description = "Client for talking to an Open API powered server";
       homepage = "https://github.com/jhthorsen/openapi-client";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -19779,7 +19779,7 @@ with self; {
     meta = {
       description = "Perl Open OpenDocument Connector";
       license = with lib.licenses; [ lgpl21Only ];
-      maintainers = [ maintainers.wentasah ];
+      maintainers = [ lib.maintainers.wentasah ];
     };
   };
 
@@ -19853,7 +19853,7 @@ with self; {
       description = "Perl extension for Apache ZooKeeper";
       homepage = "https://github.com/mark-5/p5-net-zookeeper";
       license = with lib.licenses; [ asl20 ];
-      maintainers = teams.deshaw.members ++ [ maintainers.ztzg ];
+      maintainers = lib.teams.deshaw.members ++ [ maintainers.ztzg ];
     };
   };
 
@@ -19975,7 +19975,7 @@ with self; {
       description = "Execute loops using parallel forked subprocesses";
       homepage = "https://github.com/pmorch/perl-Parallel-Loops";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -19991,7 +19991,7 @@ with self; {
       description = "Parallel processing using pipe(2) for communication and synchronization";
       homepage = "https://github.com/skaji/Parallel-Pipes";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -20087,7 +20087,7 @@ with self; {
     meta = {
       description = "General function library for safer, more secure programming";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -20141,9 +20141,9 @@ with self; {
       url = "mirror://cpan/authors/id/J/JM/JMACFARLA/Parse-Win32Registry-1.1.tar.gz";
       hash = "sha256-wWOyAr5q17WPSEZJT/crjJqXloPKmU5DgOmsZWTcBbo=";
     };
-    meta = with lib; {
+    meta = {
       description = "Module for parsing Windows Registry files";
-      license = with licenses; [ artistic1 gpl1Only ];
+      license = with lib.licenses; [ artistic1 gpl1Only ];
     };
   };
 
@@ -20200,7 +20200,7 @@ with self; {
       description = "Parser for the IRC protocol";
       homepage = "https://github.com/bingos/parse-irc";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -20230,7 +20230,7 @@ with self; {
     meta = {
       description = "Parser/Generator of human-readable conf files";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -20399,7 +20399,7 @@ with self; {
       description = "Minimalist PBKDF2 (RFC 2898) with HMAC-SHA1 or HMAC-SHA2";
       homepage = "https://github.com/dagolden/PBKDF2-Tiny";
       license = with lib.licenses; [ asl20 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -20757,7 +20757,7 @@ with self; {
       description = "LDAP client library";
       homepage = "https://ldap.perl.org";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -20824,7 +20824,7 @@ with self; {
       description = "Pure-Perl Core-Only replacement for pkg-config";
       homepage = "https://metacpan.org/pod/PkgConfig";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
       mainProgram = "ppkg-config";
     };
   };
@@ -21048,7 +21048,7 @@ with self; {
       description = "Perl Language Server";
       homepage = "https://github.com/FractalBoy/perl-language-server";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.artturin ];
+      maintainers = [ lib.maintainers.artturin ];
       mainProgram = "pls";
     };
   };
@@ -21102,7 +21102,7 @@ with self; {
       description = "Portable, event-loop agnostic eventy networking and multitasking";
       homepage = "http://poe.perl.org";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
     };
   };
 
@@ -21117,7 +21117,7 @@ with self; {
       description = "Reusable tests for POE::Loop authors";
       homepage = "https://search.cpan.org/dist/POE-Test-Loops";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = teams.deshaw.members;
+      maintainers = lib.teams.deshaw.members;
       mainProgram = "poe-gen-tests";
     };
   };
@@ -21211,7 +21211,7 @@ with self; {
     meta = {
       description = "Pattern-based Perl Recognizer";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.artturin ];
+      maintainers = [ lib.maintainers.artturin ];
     };
   };
 
@@ -21381,7 +21381,7 @@ with self; {
       description = "Redis protocol parser/encoder with asynchronous capabilities";
       homepage = "https://github.com/und3f/protocol-redis";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -21397,7 +21397,7 @@ with self; {
       description = "Optimized pure-perl Redis protocol parser/encoder";
       homepage = "https://github.com/Grinnz/Protocol-Redis-Faster";
       license = with lib.licenses; [ artistic2 ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -22123,7 +22123,7 @@ with self; {
       description = "Date and time regexps";
       homepage = "https://github.com/manwar/Regexp-Common-time";
       license = with lib.licenses; [ artistic2 mit bsd3 ];
-      maintainers = [ maintainers.artturin ];
+      maintainers = [ lib.maintainers.artturin ];
     };
   };
 
@@ -22548,7 +22548,7 @@ with self; {
       description = "Fast, compact, powerful binary deserialization";
       homepage = "https://github.com/Sereal/Sereal";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.thoughtpolice ];
+      maintainers = [ lib.maintainers.thoughtpolice ];
     };
   };
 
@@ -22564,7 +22564,7 @@ with self; {
       description = "Fast, compact, powerful binary serialization";
       homepage = "https://github.com/Sereal/Sereal";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.thoughtpolice ];
+      maintainers = [ lib.maintainers.thoughtpolice ];
     };
   };
 
@@ -22580,7 +22580,7 @@ with self; {
     meta = {
       description = "Fast, compact, powerful binary (de-)serialization";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.thoughtpolice ];
+      maintainers = [ lib.maintainers.thoughtpolice ];
     };
   };
 
@@ -22633,7 +22633,7 @@ with self; {
       description = "Secure, efficient, simple random session token generation";
       homepage = "https://github.com/hoytech/Session-Token";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -22701,7 +22701,7 @@ with self; {
       description = "Comments that do more than just sit there";
       homepage = "https://github.com/neilb/Smart-Comments";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -23351,7 +23351,7 @@ with self; {
       description = "Simple diff to String";
       homepage = "https://github.com/yappo/p5-String-Diff";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -23904,7 +23904,7 @@ with self; {
     meta = {
       description = "Read Perl's symbol table programmatically";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -23978,7 +23978,7 @@ with self; {
     meta = {
       description = "Try/catch/finally syntax for perl";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -23991,7 +23991,7 @@ with self; {
     };
     meta = {
       description = "Use mmap to map in a file as a Perl variable";
-      maintainers = with maintainers; [ peterhoeg ];
+      maintainers = with lib.maintainers; [ peterhoeg ];
       license = with lib.licenses; [ gpl2Plus ];
     };
   };
@@ -24006,7 +24006,7 @@ with self; {
     meta = {
       description = "Memory information";
       license = with lib.licenses; [ gpl2Plus ];
-      maintainers = [ maintainers.pSub ];
+      maintainers = [ lib.maintainers.pSub ];
     };
   };
 
@@ -24048,7 +24048,7 @@ with self; {
     meta = {
       description = "Set CPU affinity for processes";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -24786,7 +24786,7 @@ with self; {
       homepage = "https://metacpan.org/pod/Test2::Tools::FFI";
       description = "Tools for testing FFI";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -24803,7 +24803,7 @@ with self; {
       homepage = "https://metacpan.org/pod/Test2::Tools::MemoryCycle";
       description = "Check for memory leaks and circular memory references";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ tomasajt ];
+      maintainers = with lib.maintainers; [ tomasajt ];
     };
   };
 
@@ -25723,7 +25723,7 @@ with self; {
       description = "Mysqld runner for tests";
       homepage = "https://github.com/kazuho/p5-test-mysqld";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -26690,7 +26690,7 @@ with self; {
       description = "Various subroutines to format text";
       homepage = "https://github.com/shlomif/perl-Module-Format";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ bcdarwin ];
+      maintainers = with lib.maintainers; [ bcdarwin ];
     };
   };
 
@@ -26705,7 +26705,7 @@ with self; {
     meta = {
       description = "Generate a colorful HTML diff of strings/files";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -26788,7 +26788,7 @@ with self; {
       description = "Test environment setup for development with IDE";
       homepage = "https://github.com/wchristian/Test-InDistDir";
       license = with lib.licenses; [ wtfpl ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -26843,7 +26843,7 @@ with self; {
     meta = {
       description = "Generate random Latin looking text";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
       mainProgram = "lorem";
     };
   };
@@ -27278,7 +27278,7 @@ with self; {
     meta = {
       description = "Extract collocations and Ngrams from text";
       license = with lib.licenses; [ gpl2Plus ];
-      maintainers = [ maintainers.bzizou ];
+      maintainers = [ lib.maintainers.bzizou ];
     };
   };
 
@@ -27425,7 +27425,7 @@ with self; {
     meta = {
       description = "Hashes (and objects based on hashes) with encrypting fields";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -27671,7 +27671,7 @@ with self; {
     meta = {
       description = "Perl module to deal with time periods";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.winpat ];
+      maintainers = [ lib.maintainers.winpat ];
     };
   };
 
@@ -27686,7 +27686,7 @@ with self; {
       description = "Object Oriented time objects";
       homepage = "https://metacpan.org/release/Time-Piece";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -27975,7 +27975,7 @@ with self; {
     meta = {
       description = "Preparation of Internationalized Strings (RFC 3454)";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -27991,7 +27991,7 @@ with self; {
       description = "Encoding and decoding of UTF-8 encoding form";
       homepage = "https://github.com/chansen/p5-unicode-utf8";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = with maintainers; [ sgo ];
+      maintainers = with lib.maintainers; [ sgo ];
     };
   };
 
@@ -28273,7 +28273,7 @@ with self; {
     meta = {
       description = "File manager USING vim itself";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.chreekat ];
+      maintainers = [ lib.maintainers.chreekat ];
       mainProgram = "vidir";
     };
   };
@@ -28615,7 +28615,7 @@ with self; {
     meta = {
       description = "Perl extension for inclusive (1.0 and 1.1) and exclusive canonicalization of XML using libxml2";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.sgo ];
+      maintainers = [ lib.maintainers.sgo ];
     };
   };
 
@@ -29170,7 +29170,7 @@ with self; {
     meta = {
       description = "XS functions to assist in parsing keyword syntax";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
@@ -29187,7 +29187,7 @@ with self; {
     meta = {
       description = "XS functions to assist in parsing sub-like syntax";
       license = with lib.licenses; [ artistic1 gpl1Plus ];
-      maintainers = [ maintainers.zakame ];
+      maintainers = [ lib.maintainers.zakame ];
     };
   };
 
