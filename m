From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] wangle: 2025.02.03.00 -> 2025.02.10.00
Date: Thu, 20 Feb 2025 03:44:41 +0000
Message-ID: <383547.patch.5a60362342d1@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/5a60362342d17e2464762010be25d02ae827b835
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/wangle/compare/refs/tags/v2025.02.03.00...v2025.02.10.00
---
 pkgs/by-name/wa/wangle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wangle/package.nix b/pkgs/by-name/wa/wangle/package.nix
index 3ad368828ebf..fbf0705e3cef 100644
--- a/pkgs/by-name/wa/wangle/package.nix
+++ b/pkgs/by-name/wa/wangle/package.nix
@@ -23,7 +23,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wangle";
-  version = "2025.02.03.00";
+  version = "2025.02.10.00";
 
   outputs = [
     "out"
