From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] albert: 0.26.13 -> 0.27.4
Date: Thu, 06 Mar 2025 16:05:21 +0000
Message-ID: <387630.patch.e307241a3648@nixpkgs.nixlore.dev>
In-Reply-To: <387630@nixpkgs.nixlore.dev>
References: <387630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387630/commits/e307241a364844d1ddae53967e4fe15c374d0c72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/albert/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/albert/package.nix b/pkgs/by-name/al/albert/package.nix
index ea79bdd0c6ba..6ad4bcfdad03 100644
--- a/pkgs/by-name/al/albert/package.nix
+++ b/pkgs/by-name/al/albert/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "albert";
-  version = "0.26.13";
+  version = "0.27.4";
 
   src = fetchFromGitHub {
     owner = "albertlauncher";
     repo = "albert";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-p/8kCj9dN9x7gEvXnHGABL9Ab5zUJP5jI2L6AvCT8Qs=";
+    hash = "sha256-hF1JWNa7KhZ2B3nHV2wQUwsNirXNKwIg/zTxTOSt3DU=";
     fetchSubmodules = true;
   };
 
