From: "vitalii" <vitalii.voloshyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-easyfocus: 0.2.0 -> 0.2.0-unstable-2025-01-15
Date: Wed, 15 Jan 2025 09:47:55 +0000
Message-ID: <374002.patch.8a46507b9d42@nixpkgs.nixlore.dev>
In-Reply-To: <374002@nixpkgs.nixlore.dev>
References: <374002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374002/commits/8a46507b9d42c33c4d38d411fd19a24543f4134c
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-easyfocus/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sw/sway-easyfocus/package.nix b/pkgs/by-name/sw/sway-easyfocus/package.nix
index 65d7ed9018c2..3ffe40a15af5 100644
--- a/pkgs/by-name/sw/sway-easyfocus/package.nix
+++ b/pkgs/by-name/sw/sway-easyfocus/package.nix
@@ -15,16 +15,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "sway-easyfocus";
-  version = "0.2.0";
+  version = "0.2.0-unstable-2025-01-15";
 
   src = fetchFromGitHub {
     owner = "edzdez";
     repo = "sway-easyfocus";
-    tag = version;
-    hash = "sha256-ogqstgJqUczn0LDwpOAppC1J/Cs0IEOAXjNAnbiKn6M=";
+
+    rev = "4c1df53f630ac8791479eabfc9656b57de5e32e6";
+    hash = "sha256-c3vDtettZuwopI/3ShIPIAokzYqPL9Q9hDXS6xmxm8c=";
   };
 
-  cargoHash = "sha256-lAyKW6tjb4lVNA8xtvXLYYiLeKxSe/yfyY6h/f/WuP4=";
+  cargoHash = "sha256-+7CRl3KPFJ6PMMb2kmby08SiF0KlUcHc8qZtoxrc0Po=";
 
   nativeBuildInputs = [
     pkg-config
