From: =?utf-8?q?J=C3=A9r=C3=A9my_Garniaux?= <jeremy.garniaux@oslandia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zotero-beta: 7.0.0-111 -> 7.1.17
Date: Thu, 06 Mar 2025 22:39:35 +0000
Message-ID: <387747.patch.8dd62ffa274c@nixpkgs.nixlore.dev>
In-Reply-To: <387747@nixpkgs.nixlore.dev>
References: <387747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387747/commits/8dd62ffa274caccdb31fae636b14d003233e7570
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero-beta/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 9b4f1eca9b57..9052e77f745d 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation rec {
   pname = "zotero";
-  version = "7.0.0-beta.111+b4f6c050e";
+  version = "7.1-beta.17+05f3ea3b8";
 
   src =
     let
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     in
     fetchurl {
       url = "https://download.zotero.org/client/beta/${escapedVersion}/Zotero-${escapedVersion}_linux-x86_64.tar.bz2";
-      hash = "sha256-pZsmS4gKCT8UAjz9IJg5C7n4kk7bWT/7H5ONF20CzPM=";
+      hash = "sha256-L2pUBoZXrWVc2aYnnuFih64OwNJZtJa+gQ2EPRq0yxI=";
     };
 
   dontPatchELF = true;
