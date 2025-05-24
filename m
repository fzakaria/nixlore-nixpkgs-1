From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvoikko: 4.3.2 -> 4.3.3
Date: Sat, 24 May 2025 10:07:20 +0000
Message-ID: <410464.patch.1b29695c8bb7@nixpkgs.nixlore.dev>
In-Reply-To: <410464@nixpkgs.nixlore.dev>
References: <410464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410464/commits/1b29695c8bb75f97e3fe9b06b558e4ee3bd7a119
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/voikko/corevoikko/compare/rel-libvoikko-4.3.2...rel-libvoikko-4.3.3
---
 pkgs/by-name/li/libvoikko/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libvoikko/package.nix b/pkgs/by-name/li/libvoikko/package.nix
index 1c48c08fa53f..bb3f37578008 100644
--- a/pkgs/by-name/li/libvoikko/package.nix
+++ b/pkgs/by-name/li/libvoikko/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libvoikko";
-  version = "4.3.2";
+  version = "4.3.3";
 
   src = fetchFromGitHub {
     owner = "voikko";
     repo = "corevoikko";
     tag = "rel-libvoikko-${finalAttrs.version}";
-    hash = "sha256-0MIQ54dCxyAfdgYWmmTVF+Yfa15K2sjJyP1JNxwHP2M=";
+    hash = "sha256-iWBIXAJKzjSP5mEBSfI+uZl0b2wRsjrYfdX2cHF/uuk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libvoikko";
