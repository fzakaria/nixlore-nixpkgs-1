From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] fbthrift: 2025.02.03.00 -> 2025.02.10.00
Date: Sun, 09 Feb 2025 17:41:30 +0000
Message-ID: <380680.patch.d63e9f236678@nixpkgs.nixlore.dev>
In-Reply-To: <380680@nixpkgs.nixlore.dev>
References: <380680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380680/commits/d63e9f2366780240313dc0cf7dc47db86b5cfe1e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/fbthrift/compare/refs/tags/v2025.02.03.00...v2025.02.10.00
---
 pkgs/by-name/fb/fbthrift/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index afef7eefb4e3..c69aeb48bd97 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fbthrift";
-  version = "2025.02.03.00";
+  version = "2025.02.10.00";
 
   outputs = [
     # Trying to split this up further into `bin`, `out`, and `dev`
