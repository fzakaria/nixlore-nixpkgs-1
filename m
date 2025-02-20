From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] fb303: 2025.02.03.00 -> 2025.02.10.00
Date: Thu, 20 Feb 2025 03:44:43 +0000
Message-ID: <383547.patch.d0c70b4cfd8a@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/d0c70b4cfd8a43a8e96aadd62613d0487cd65496
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebook/fb303/compare/refs/tags/v2025.02.03.00...v2025.02.10.00
---
 pkgs/by-name/fb/fb303/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fb/fb303/package.nix b/pkgs/by-name/fb/fb303/package.nix
index 78aa0be2c535..82ece3cd5621 100644
--- a/pkgs/by-name/fb/fb303/package.nix
+++ b/pkgs/by-name/fb/fb303/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fb303";
-  version = "2025.02.03.00";
+  version = "2025.02.10.00";
 
   outputs = [
     "out"
