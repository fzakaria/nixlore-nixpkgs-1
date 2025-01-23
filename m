From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ircdHybrid: 8.2.45 -> 8.2.46
Date: Thu, 23 Jan 2025 02:33:56 +0000
Message-ID: <375977.patch.cb2735b089a2@nixpkgs.nixlore.dev>
In-Reply-To: <375977@nixpkgs.nixlore.dev>
References: <375977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375977/commits/cb2735b089a2ba645c7ffb9c78f42d3c21c24313
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ircdHybrid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/ircdHybrid/package.nix b/pkgs/by-name/ir/ircdHybrid/package.nix
index 2b06203956f4..9f356b0a685d 100644
--- a/pkgs/by-name/ir/ircdHybrid/package.nix
+++ b/pkgs/by-name/ir/ircdHybrid/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ircd-hybrid";
-  version = "8.2.45";
+  version = "8.2.46";
 
   src = fetchurl {
     url = "mirror://sourceforge/ircd-hybrid/ircd-hybrid-${version}.tgz";
-    sha256 = "sha256-lRrgMqsEqHtH5gIzngfg0Gtuh71aTrM087OVvhT3XkQ=";
+    sha256 = "sha256-pdXI8YiPqC+97XoxNFb1plm4cfLOB+b/getajXPzx0s=";
   };
 
   buildInputs = [
