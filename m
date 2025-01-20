From: "cy" <cy@cy7.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpnc: unstable-2021-11-04 -> unstable-2024-12-20
Date: Mon, 20 Jan 2025 18:55:11 +0000
Message-ID: <375356.patch.1f7b32cce34e@nixpkgs.nixlore.dev>
In-Reply-To: <375356@nixpkgs.nixlore.dev>
References: <375356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375356/commits/1f7b32cce34e4302aaf078e3785719cb495daf5f
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/streambinder/vpnc/commits/d58afaaafb6a43cb21bb08282b54480d7b2cc6ab/
---
 pkgs/by-name/vp/vpnc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vpnc/package.nix b/pkgs/by-name/vp/vpnc/package.nix
index 3ffd36234aeb..4dcd434c04a2 100644
--- a/pkgs/by-name/vp/vpnc/package.nix
+++ b/pkgs/by-name/vp/vpnc/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "vpnc";
-  version = "unstable-2021-11-04";
+  version = "unstable-2024-12-20";
 
   src = fetchFromGitHub {
     owner = "streambinder";
     repo = "vpnc";
-    rev = "c8bb5371b881f8853f191c495e762f834c9def5d";
-    sha256 = "1j1p83nfc2fpwczjcggsby0b44hk97ky0s6vns6md3awlbpgdn57";
+    rev = "d58afaaafb6a43cb21bb08282b54480d7b2cc6ab";
+    sha256 = "sha256-79DaK1s+YmROKbcWIXte+GZh0qq9LAQlSmczooR86H8=";
     fetchSubmodules = true;
   };
 
