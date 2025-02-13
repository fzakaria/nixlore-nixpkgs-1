From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-back: 0.31.0 -> 0.32.0
Date: Thu, 13 Feb 2025 00:42:59 +0000
Message-ID: <381610.patch.7e5d18b1b151@nixpkgs.nixlore.dev>
In-Reply-To: <381610@nixpkgs.nixlore.dev>
References: <381610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381610/commits/7e5d18b1b15164f083134c5ccd70cea2ea7f78e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-back/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-back/package.nix b/pkgs/by-name/gn/gnustep-back/package.nix
index 3ba7512c4b67..94b4cdf356e5 100644
--- a/pkgs/by-name/gn/gnustep-back/package.nix
+++ b/pkgs/by-name/gn/gnustep-back/package.nix
@@ -14,11 +14,11 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-back";
-  version = "0.31.0";
+  version = "0.32.0";
 
   src = fetchzip {
     url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-back-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-CjcoXlKiPVPJMOdrBKjxiNauTZvLcId5Lb8DzbgBbBg=";
+    sha256 = "sha256-E9rg3ySRUXSVgdPLeg1WrMO8u+SHHmM2Kb/XDAYqIOQ=";
   };
 
   nativeBuildInputs = [
