From: "Stephen Stubbs" <stubbsstephen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero: 7.0 -> 7.0.3
Date: Fri, 30 Aug 2024 19:34:02 +0000
Message-ID: <338458.patch.1a3c43de1fc8@nixpkgs.nixlore.dev>
In-Reply-To: <338458@nixpkgs.nixlore.dev>
References: <338458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338458/commits/1a3c43de1fc82c34467358a433ac7e2f1477c1b2
X-GitHub-Login: stephenstubbs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/zotero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/zotero/default.nix b/pkgs/applications/office/zotero/default.nix
index 1a71c08c1f87..7b9a22ff0721 100644
--- a/pkgs/applications/office/zotero/default.nix
+++ b/pkgs/applications/office/zotero/default.nix
@@ -20,11 +20,11 @@
 
 stdenv.mkDerivation rec {
   pname = "zotero";
-  version = "7.0";
+  version = "7.0.3";
 
   src = fetchurl {
     url = "https://download.zotero.org/client/release/${version}/Zotero-${version}_linux-x86_64.tar.bz2";
-    hash = "sha256-0CAiK8HY/udup51zB6I2o4jvOHvSJGm+5JehHk8F/Io=";
+    hash = "sha256-W5/j5ohrx/X0qlOiWWtB/FEF9aZCnbbAA3pcL8R6yy0=";
   };
 
   dontPatchELF = true;
