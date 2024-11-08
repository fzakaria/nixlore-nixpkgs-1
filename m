From: "misilelaboratory" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2: 0.6.7 -> 0.6.8
Date: Fri, 08 Nov 2024 11:28:21 +0000
Message-ID: <354459.patch.a9669e1be8c7@nixpkgs.nixlore.dev>
In-Reply-To: <354459@nixpkgs.nixlore.dev>
References: <354459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354459/commits/a9669e1be8c7f86421fb9d4088fefb8bfd639f57
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelaboratory <misileminecord@gmail.com>
---
 pkgs/by-name/d2/d2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index 4b36b32fe0a2..dcfac802de43 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -9,16 +9,16 @@
 
 buildGo123Module rec {
   pname = "d2";
-  version = "0.6.7";
+  version = "0.6.8";
 
   src = fetchFromGitHub {
     owner = "terrastruct";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-HD59q4GFrkjLvQQdYGA7ISwXJztweRxoV5AWbHinTx8=";
+    hash = "sha256-Sd4AkXKQVRJIgQTb7BbDNb8DbULyoWX8TuFtiu+Km5Y=";
   };
 
-  vendorHash = "sha256-HcWyhQFRI+dvOhUrVaL9U5PvL/CDBpaOYPXSkYzIYf4=";
+  vendorHash = "sha256-PMqN/6kzXR0d1y1PigBE0KJ8uP14n+qQziFqGai5zLE=";
 
   excludedPackages = [ "./e2etests" ];
 
