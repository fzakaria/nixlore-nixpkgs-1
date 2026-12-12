From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krep: 3.1.0 -> 4.0.0
Date: Sat, 12 Dec 2026 07:58:20 +0000
Message-ID: <601189.patch.ab4ea9c39d23@nixpkgs.nixlore.dev>
In-Reply-To: <601189@nixpkgs.nixlore.dev>
References: <601189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601189/commits/ab4ea9c39d2395ea878e3ca7decdf285d56a7843
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krep/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kr/krep/package.nix b/pkgs/by-name/kr/krep/package.nix
index c14577bd4257..c195cc9df0b6 100644
--- a/pkgs/by-name/kr/krep/package.nix
+++ b/pkgs/by-name/kr/krep/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "krep";
-  version = "3.1.0";
+  version = "4.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "davidesantangelo";
     repo = "krep";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Aswyc1TDHRfFYutFpKnIbs/1puYeztVgowqbi+D4J0Q=";
+    hash = "sha256-VCc0WadiBR62PpYBzN2ZHJL3GwKhENIXLP2p4NdEP30=";
   };
 
   makeFlags = [
