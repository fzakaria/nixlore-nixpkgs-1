From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xastir: 2.2.0 -> 2.2.2
Date: Sun, 25 May 2025 16:33:04 +0000
Message-ID: <410842.patch.30f53978cef4@nixpkgs.nixlore.dev>
In-Reply-To: <410842@nixpkgs.nixlore.dev>
References: <410842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410842/commits/30f53978cef4effec1e25eb5af0bf47aa71ed385
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Xastir/Xastir/releases/tag/Release-2.2.2
---
 pkgs/by-name/xa/xastir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xastir/package.nix b/pkgs/by-name/xa/xastir/package.nix
index a9050f519a85..ae8908f7f15c 100644
--- a/pkgs/by-name/xa/xastir/package.nix
+++ b/pkgs/by-name/xa/xastir/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xastir";
-  version = "2.2.0";
+  version = "2.2.2";
 
   src = fetchFromGitHub {
     owner = "xastir";
     repo = "xastir";
     tag = "Release-${version}";
-    hash = "sha256-EQXSfH4b5vMiprFcMXCUDNl+R1cHSj9CyhZnUPAMoCw=";
+    hash = "sha256-bpT8F3xURo9jRxBrGGflmcLD6U7F+FTW+VAK1WCgqF4=";
   };
 
   nativeBuildInputs = [
