From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ants: 2.6.1 -> 2.6.2
Date: Tue, 10 Jun 2025 21:01:06 +0000
Message-ID: <415696.patch.c740ae69653b@nixpkgs.nixlore.dev>
In-Reply-To: <415696@nixpkgs.nixlore.dev>
References: <415696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415696/commits/c740ae69653baa8d8d61727378ffcbceb3568d2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ants/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/ants/package.nix b/pkgs/by-name/an/ants/package.nix
index cba55f330ec0..f6ee7b2339a2 100644
--- a/pkgs/by-name/an/ants/package.nix
+++ b/pkgs/by-name/an/ants/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ANTs";
-  version = "2.6.1";
+  version = "2.6.2";
 
   src = fetchFromGitHub {
     owner = "ANTsX";
     repo = "ANTs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H/5X6cCjv+7KuZGJ7D4d5VxlpOqbO80U+7CoYnY/dsU=";
+    hash = "sha256-TQR3HghaFBBiHl5oz3vmu7DIGT8UY5/CxY0pP0bLZx4=";
   };
 
   nativeBuildInputs = [
