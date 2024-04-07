From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.Rarr: fix build
Date: Sun, 07 Apr 2024 21:28:26 +0000
Message-ID: <302433.patch.fa04bf2432ed@nixpkgs.nixlore.dev>
In-Reply-To: <302433@nixpkgs.nixlore.dev>
References: <302433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302433/commits/fa04bf2432ed9d66b0c7d5baab14932ac6c0bc9a
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 994b6349a616..76b40ea7da83 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -624,6 +624,7 @@ let
     HiCDCPlus = [ pkgs.zlib.dev ];
     PopGenome = [ pkgs.zlib.dev ];
     QuasR = with pkgs; [ zlib.dev xz.dev bzip2.dev ];
+    Rarr = [ pkgs.zlib.dev ];
     Rbowtie2 = [ pkgs.zlib.dev ];
     maftools = with pkgs; [ zlib.dev bzip2 xz.dev ];
     Rmmquant = [ pkgs.zlib.dev ];
