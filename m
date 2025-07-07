From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powertabeditor: 2.0.21 -> 2.0.22
Date: Mon, 07 Jul 2025 23:22:40 +0000
Message-ID: <423336.patch.cabc8db4bfd2@nixpkgs.nixlore.dev>
In-Reply-To: <423336@nixpkgs.nixlore.dev>
References: <423336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423336/commits/cabc8db4bfd28a9197ff57dad54c9dc0d9da8a29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powertabeditor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powertabeditor/package.nix b/pkgs/by-name/po/powertabeditor/package.nix
index 3e28bcf0a954..0825bbf51d7f 100644
--- a/pkgs/by-name/po/powertabeditor/package.nix
+++ b/pkgs/by-name/po/powertabeditor/package.nix
@@ -19,13 +19,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "powertabeditor";
-  version = "2.0.21";
+  version = "2.0.22";
 
   src = fetchFromGitHub {
     owner = "powertab";
     repo = "powertabeditor";
     tag = finalAttrs.version;
-    hash = "sha256-mYFguVcF7Xb6rXIIMXAUzRYddlvQDRj7zu6on7GGGeA=";
+    hash = "sha256-VqTtzAWNghMoiYH0QVerQRdqVltZUz0Wgs5t3SvjyN4=";
   };
 
   nativeBuildInputs = [
