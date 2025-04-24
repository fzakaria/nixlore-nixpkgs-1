From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtorganizer-mkcal: 0-unstable-2025-02-19 -> 0-unstable-2025-04-24
Date: Thu, 24 Apr 2025 22:07:57 +0000
Message-ID: <401571.patch.aa53faaaa548@nixpkgs.nixlore.dev>
In-Reply-To: <401571@nixpkgs.nixlore.dev>
References: <401571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401571/commits/aa53faaaa54804faa90069ff807f6df63d607fac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtorganizer-mkcal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
index 07085a003207..6a0e30811d64 100644
--- a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
+++ b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtorganizer-mkcal";
-  version = "0-unstable-2025-02-19";
+  version = "0-unstable-2025-04-24";
 
   src = fetchFromGitHub {
     owner = "dcaliste";
     repo = "qtorganizer-mkcal";
-    rev = "312412de3f810fbedc7c4f27bd33adb2c3fbe967";
-    hash = "sha256-uv2cEs84bM614vg5K+t4vyXas+1b5Jm39tfGSwWj6n0=";
+    rev = "45906b1df8ad758a824369873f423d9e0c457fbf";
+    hash = "sha256-sgYCO8LxBFhMkjGnKVvOx2d4hyw9Oa5lbu6LKhuwl8s=";
   };
 
   postPatch = ''
