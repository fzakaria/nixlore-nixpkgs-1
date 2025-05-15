From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matomo: 5.3.1 -> 5.4.0-b2.20250505182530
Date: Thu, 15 May 2025 10:24:10 +0000
Message-ID: <407316.patch.03d62910c26d@nixpkgs.nixlore.dev>
In-Reply-To: <407316@nixpkgs.nixlore.dev>
References: <407316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407316/commits/03d62910c26d1905243bf0bab05b357ebf30c97e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matomo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matomo/package.nix b/pkgs/by-name/ma/matomo/package.nix
index 37145774f515..c31cd0d52831 100644
--- a/pkgs/by-name/ma/matomo/package.nix
+++ b/pkgs/by-name/ma/matomo/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matomo";
-  version = "5.3.1";
+  version = "5.4.0-b2.20250505182530";
 
   src = fetchurl {
     url = "https://builds.matomo.org/matomo-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ynG5M21YQzGhII19kmJv0y5L3HIoEdf30dZA+nScuYA=";
+    hash = "sha256-izOd2aBXHNmXGF65rjpcUFGDCSFqPSt3LnliXPjMfUo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
