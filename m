From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotrace: 0.31.9 -> 0.31.10
Date: Fri, 09 May 2025 16:25:51 +0000
Message-ID: <405636.patch.bfc3565a296a@nixpkgs.nixlore.dev>
In-Reply-To: <405636@nixpkgs.nixlore.dev>
References: <405636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405636/commits/bfc3565a296a56fa2e6cd0eff2cbc394960a0100
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/autotrace/autotrace/compare/0.31.9...0.31.10
Changelog: https://github.com/autotrace/autotrace/releases/tag/0.31.10
---
 pkgs/by-name/au/autotrace/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/au/autotrace/package.nix b/pkgs/by-name/au/autotrace/package.nix
index c6505c519f05..0db4a5c722cc 100644
--- a/pkgs/by-name/au/autotrace/package.nix
+++ b/pkgs/by-name/au/autotrace/package.nix
@@ -15,24 +15,15 @@
 
 stdenv.mkDerivation rec {
   pname = "autotrace";
-  version = "0.31.9";
+  version = "0.31.10";
 
   src = fetchFromGitHub {
     owner = "autotrace";
     repo = "autotrace";
     rev = version;
-    hash = "sha256-8qqB6oKmbz95dNLtdLvb69cEj/P7TzdoKEyJ8+4ITzs=";
+    hash = "sha256-PbEK5+7jcYIwYmgxBIOpNyj2KJNPfqKBKb+wYwoLKSo=";
   };
 
-  patches = [
-    (fetchpatch {
-      # https://github.com/autotrace/autotrace/pull/105
-      name = "imagemagick7-support.patch";
-      url = "https://github.com/autotrace/autotrace/compare/170488e1871d50aad7a800b901e33ded7d31773a...c26a2a059926c595a00839c8d9961e9381206579.patch";
-      hash = "sha256-Q82LRF/BsJ/Ii2s+7yaYHs9agMKYVYIMnbwqz8P92s0=";
-    })
-  ];
-
   nativeBuildInputs = [
     autoreconfHook
     gettext
