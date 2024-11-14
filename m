From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-restart: 0.2.0 -> 0.3.0
Date: Thu, 14 Nov 2024 05:18:07 +0000
Message-ID: <355822.patch.c8fa2bffecde@nixpkgs.nixlore.dev>
In-Reply-To: <355822@nixpkgs.nixlore.dev>
References: <355822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355822/commits/c8fa2bffecde23e4e3b1a26427ed0f04c06cb4f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-restart/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wl-restart/package.nix b/pkgs/by-name/wl/wl-restart/package.nix
index 7639d144eb33..df3ff21ae674 100644
--- a/pkgs/by-name/wl/wl-restart/package.nix
+++ b/pkgs/by-name/wl/wl-restart/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wl-restart";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "Ferdi265";
     repo = "wl-restart";
     rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-pMsYLU9pjN2cgz7FxJJwkDHKJt1mIAuagJSBjrPUMAM=";
+    hash = "sha256-wLaZBqw/Yx0Oc7s3ffAmx3zakjhEBHM09uJcfsVHbnQ=";
   };
 
   cmakeFlags = [ (lib.cmakeBool "INSTALL_DOCUMENTATION" true) ];
