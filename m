From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pikchr: 0-unstable-2024-02-12 -> 0-unstable-2025-02-28
Date: Sat, 01 Mar 2025 22:08:32 +0000
Message-ID: <386234.patch.49e3dd4a7eb8@nixpkgs.nixlore.dev>
In-Reply-To: <386234@nixpkgs.nixlore.dev>
References: <386234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386234/commits/49e3dd4a7eb8aace37542cf3e5b9498b22f16fb9
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pikchr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pikchr/package.nix b/pkgs/by-name/pi/pikchr/package.nix
index afb2ddf44aaf..270f0f0a3b6f 100644
--- a/pkgs/by-name/pi/pikchr/package.nix
+++ b/pkgs/by-name/pi/pikchr/package.nix
@@ -10,12 +10,12 @@
 stdenv.mkDerivation {
   pname = "pikchr";
   # To update, use the last check-in in https://pikchr.org/home/timeline?r=trunk
-  version = "0-unstable-2024-02-12";
+  version = "0-unstable-2025-02-28";
 
   src = fetchfossil {
     url = "https://pikchr.org/home";
-    rev = "ae3317b0ec2e635c";
-    hash = "sha256-kCbd6XAaUCwFVYOPPLIux7wW62KRfVnfaxT8Z1RGFfc=";
+    rev = "b7fbd56c4eb82ab9";
+    hash = "sha256-7oW1IYYk3YKPjOUPP6qYIdR0oGo9pRDDlyu30J4B3bI=";
   };
 
   # can't open generated html files
