From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-hyprland: 0-unstable-2025-03-18 -> 0-unstable-2025-06-11
Date: Sat, 14 Jun 2025 04:39:04 +0000
Message-ID: <416590.patch.35fc4f4cdbd3@nixpkgs.nixlore.dev>
In-Reply-To: <416590@nixpkgs.nixlore.dev>
References: <416590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416590/commits/35fc4f4cdbd37b02275a701f8e53296b60515d58
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-hyprland/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ii/iio-hyprland/package.nix b/pkgs/by-name/ii/iio-hyprland/package.nix
index 7bb56368cbb8..71a4370f70fc 100644
--- a/pkgs/by-name/ii/iio-hyprland/package.nix
+++ b/pkgs/by-name/ii/iio-hyprland/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "iio-hyprland";
-  version = "0-unstable-2025-03-18";
+  version = "0-unstable-2025-06-11";
 
   src = fetchFromGitHub {
     owner = "JeanSchoeller";
     repo = "iio-hyprland";
-    rev = "87a4ff78fee17f1120125e50cb36084ebfd8739f";
-    hash = "sha256-lmzSEP6oqnnOfiwMzMtp33lUlOqrVtbliMEnO8Pl/4s=";
+    rev = "f7ae269294bc812e966b9b60b89beefcdfd68821";
+    hash = "sha256-tWMjZ5DktOIvgl45RRgaOF0x5Kj5gsKZG79LGNLyw58=";
   };
 
   buildInputs = [ dbus ];
