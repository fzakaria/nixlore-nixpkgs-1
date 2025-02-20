From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] wangle: 2025.01.27.00 -> 2025.02.03.00
Date: Thu, 20 Feb 2025 03:44:32 +0000
Message-ID: <383547.patch.023fa67b3f5b@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/023fa67b3f5bb1243333ff1e74ce265e8efab8bd
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/wangle/compare/refs/tags/v2025.01.27.00...v2025.02.03.00
---
 pkgs/by-name/wa/wangle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index ed13b75dd263..3ad368828ebf 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wangle";
-  version = "2025.01.27.00";
+  version = "2025.02.03.00";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebook";
     repo = "wangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aZnDqMQ2Xh/v5zhyvR8ovHgISjTy8eGoGXg69Ee3Ejk=";
+    hash = "sha256-IlMdYOQH0iqxObyFM1F4cZqOgSbCs4cOFtcsPWG8cWk=";
   };
 
   patches = [
