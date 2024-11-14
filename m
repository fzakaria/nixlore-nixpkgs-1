From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] root: 6.32.06 -> 6.32.08
Date: Thu, 14 Nov 2024 19:43:19 +0000
Message-ID: <355981.patch.48bcebe36132@nixpkgs.nixlore.dev>
In-Reply-To: <355981@nixpkgs.nixlore.dev>
References: <355981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355981/commits/48bcebe361325ad6d4e51f1df6733e61c00212b9
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/root/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
index 8991da6aab2c..7352c16d312e 100644
--- a/pkgs/applications/science/misc/root/default.nix
+++ b/pkgs/applications/science/misc/root/default.nix
@@ -55,7 +55,7 @@
 
 stdenv.mkDerivation rec {
   pname = "root";
-  version = "6.32.06";
+  version = "6.32.08";
 
   passthru = {
     tests = import ./tests { inherit callPackage; };
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
-    hash = "sha256-P8Ay2T/oSN6lrbG0fY8KhieVIyk/7gqis81Sof+rckc=";
+    hash = "sha256-Ka1JRact/xoAnDJqZbb6XuJHhJiCMlHTzvhqLL63eyc=";
   };
 
   clad_src = fetchgit {
