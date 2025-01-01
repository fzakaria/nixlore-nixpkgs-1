From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lhapdf: update meta
Date: Wed, 01 Jan 2025 08:58:25 +0000
Message-ID: <369896.patch.2fa542f004bb@nixpkgs.nixlore.dev>
In-Reply-To: <369896@nixpkgs.nixlore.dev>
References: <369896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369896/commits/2fa542f004bb7b5fc6faaa2068b8f2ceedccf7a6
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/physics/lhapdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/physics/lhapdf/default.nix b/pkgs/development/libraries/physics/lhapdf/default.nix
index 5fcba8724184..b1d42a3560db 100644
--- a/pkgs/development/libraries/physics/lhapdf/default.nix
+++ b/pkgs/development/libraries/physics/lhapdf/default.nix
@@ -53,8 +53,8 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "General purpose interpolator, used for evaluating Parton Distribution Functions from discretised data files";
-    license = licenses.gpl2;
-    homepage = "http://lhapdf.hepforge.org";
+    license = licenses.gpl3;
+    homepage = "https://www.lhapdf.org";
     platforms = platforms.unix;
     maintainers = with maintainers; [ veprbl ];
   };
