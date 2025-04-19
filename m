From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-tool: 0.2.1 -> 0.3.0
Date: Sat, 19 Apr 2025 01:11:20 +0000
Message-ID: <399910.patch.255230afd03c@nixpkgs.nixlore.dev>
In-Reply-To: <399910@nixpkgs.nixlore.dev>
References: <399910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399910/commits/255230afd03c2795fa977249398da49496e23d66
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framework-tool/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
index e57a58ab5b28..081fd718e95e 100644
--- a/pkgs/by-name/fr/framework-tool/package.nix
+++ b/pkgs/by-name/fr/framework-tool/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "framework-tool";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "FrameworkComputer";
     repo = "framework-system";
     tag = "v${version}";
-    hash = "sha256-wWattGkBn8WD3vfThlQnotQB4Q/C00AZT1BesoHcCyg=";
+    hash = "sha256-5rcmi1mnEMZnxVJ9rJ6rBNqweLBbCX9J3tbjD0VrSBk=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-kmrgtYXo2Xh4mBk64VE83UJdITHgA/y3VeBRE8gDUTY=";
+  cargoHash = "sha256-vaNel+IUX+ALgkpv7sRRp3fHn/NjxsWuctU0WMOS/44=";
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ udev ];
