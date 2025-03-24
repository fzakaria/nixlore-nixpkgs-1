From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iio-hyprland: 0-unstable-2024-09-29 -> 0-unstable-2025-03-18
Date: Mon, 24 Mar 2025 16:24:57 +0000
Message-ID: <392766.patch.7e27da4f41a3@nixpkgs.nixlore.dev>
In-Reply-To: <392766@nixpkgs.nixlore.dev>
References: <392766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392766/commits/7e27da4f41a3b35dd6cc2ecbc7941e5ff77fa1a7
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-hyprland/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ii/iio-hyprland/package.nix b/pkgs/by-name/ii/iio-hyprland/package.nix
index 5997ee5bda85..7bb56368cbb8 100644
--- a/pkgs/by-name/ii/iio-hyprland/package.nix
+++ b/pkgs/by-name/ii/iio-hyprland/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "iio-hyprland";
-  version = "0-unstable-2024-09-29";
+  version = "0-unstable-2025-03-18";
 
   src = fetchFromGitHub {
     owner = "JeanSchoeller";
     repo = "iio-hyprland";
-    rev = "bd6be6b7e0fbc8ca1a5ccbf536602838e52c347e";
-    hash = "sha256-gfH/jcrmI27OEge8OGPe7JpC0jrQJuX7v9hM/ObjjW8=";
+    rev = "87a4ff78fee17f1120125e50cb36084ebfd8739f";
+    hash = "sha256-lmzSEP6oqnnOfiwMzMtp33lUlOqrVtbliMEnO8Pl/4s=";
   };
 
   buildInputs = [ dbus ];
