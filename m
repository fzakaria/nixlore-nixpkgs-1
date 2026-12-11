From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libghostty-vt: 1.0.2 -> 1.1.0
Date: Fri, 11 Dec 2026 13:41:20 +0000
Message-ID: <600805.patch.33d3a86c384b@nixpkgs.nixlore.dev>
In-Reply-To: <600805@nixpkgs.nixlore.dev>
References: <600805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600805/commits/33d3a86c384bad8c37defb69bb9aed42dc3ce2cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libghostty-vt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
index 009f079e8507..b9e4544d4505 100644
--- a/pkgs/by-name/li/libghostty-vt/package.nix
+++ b/pkgs/by-name/li/libghostty-vt/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libghostty-vt";
-  version = "1.0.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "ghostty-org";
     repo = "ghostty";
     tag = "vt-${finalAttrs.version}";
-    hash = "sha256-/l6pAeGSLe2+ttGl/GvJJzXdHP8rg6wPhuKeyQ42QAo=";
+    hash = "sha256-hRDIEARWdJJ46XNc8NIYT7jVFsB8dL/Vsye8zNywfoc=";
   };
 
   # ./deps.nix is "${finalAttrs.src}/deps/packages.nix"
