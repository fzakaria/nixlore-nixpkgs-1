From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.rtl8189es: 2024-01-21 -> 2025-04-29
Date: Sun, 11 May 2025 16:43:07 +0000
Message-ID: <406218.patch.0c6c817aa88b@nixpkgs.nixlore.dev>
In-Reply-To: <406218@nixpkgs.nixlore.dev>
References: <406218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406218/commits/0c6c817aa88bccd94df7f1ee37b77ece059a9d92
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/jwrdegoede/rtl8189ES_linux/compare/eb51e021b0e1b6f94a4b49da3f4ee5c5fb20b715...7b43c5c7971eabea263dc2b6cc0928b84323f310
---
 pkgs/os-specific/linux/rtl8189es/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8189es/default.nix b/pkgs/os-specific/linux/rtl8189es/default.nix
index 561b7ca72e14..60c62d8222d3 100644
--- a/pkgs/os-specific/linux/rtl8189es/default.nix
+++ b/pkgs/os-specific/linux/rtl8189es/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   name = "rtl8189es-${kernel.version}-${version}";
-  version = "2024-01-21";
+  version = "2025-04-29";
 
   src = fetchFromGitHub {
     owner = "jwrdegoede";
     repo = "rtl8189ES_linux";
-    rev = "eb51e021b0e1b6f94a4b49da3f4ee5c5fb20b715";
-    sha256 = "sha256-n7Bsstr1H1RvguAyJnVqk/JgEx8WEZWaVg7ZfEYykR0=";
+    rev = "7b43c5c7971eabea263dc2b6cc0928b84323f310";
+    sha256 = "sha256-1BCrMJlXswVZrnbulrF2m0lh7jw8PgHzYPkLk6Stbx8=";
   };
 
   nativeBuildInputs = [
