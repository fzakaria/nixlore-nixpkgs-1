From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] folly: 2025.02.03.00 -> 2025.02.10.00
Date: Thu, 20 Feb 2025 03:44:38 +0000
Message-ID: <383547.patch.bd09ba63125c@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/bd09ba63125cd05054ff3c67477e2a4a4f887061
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/folly/compare/refs/tags/v2025.02.03.00...v2025.02.10.00
---
 pkgs/by-name/fo/folly/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 4e7022ba3fbb..6d9313acbe0a 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -40,7 +40,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "folly";
-  version = "2025.02.03.00";
+  version = "2025.02.10.00";
 
   # split outputs to reduce downstream closure sizes
   outputs = [
