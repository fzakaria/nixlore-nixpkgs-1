From: "javigomezo" <mail@javigomezo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiviewer: 1.36.2 -> 1.38.1
Date: Wed, 26 Feb 2025 08:34:57 +0000
Message-ID: <385201.patch.922679848eb0@nixpkgs.nixlore.dev>
In-Reply-To: <385201@nixpkgs.nixlore.dev>
References: <385201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385201/commits/922679848eb0e3b7474660f10aa866817e5db8cd
X-GitHub-Login: javigomezo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiviewer-for-f1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index e77069a76c54..45a434c5521d 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -24,15 +24,15 @@
   xorg,
 }:
 let
-  id = "203624820";
+  id = "232635194";
 in
 stdenvNoCC.mkDerivation rec {
   pname = "multiviewer-for-f1";
-  version = "1.36.2";
+  version = "1.38.1";
 
   src = fetchurl {
     url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";
-    sha256 = "sha256-b9Sx5Zcn+zQ9yFwrosHp1bTENByhBUU3VJfZA2HPoPU=";
+    sha256 = "sha256-3UgpjQdZYr48MPoqgHci6Yvo+jxK7oa3THl/JuL8tRo=";
   };
 
   nativeBuildInputs = [
