From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] druid: 31.0.0 -> 31.0.1
Date: Wed, 25 Dec 2024 13:07:42 +0000
Message-ID: <368116.patch.75bdbc29c63d@nixpkgs.nixlore.dev>
In-Reply-To: <368116@nixpkgs.nixlore.dev>
References: <368116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368116/commits/75bdbc29c63d1b8b159f6d87a972ad6d01a84328
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/druid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
index 76101c55a26b..1947205cabbb 100644
--- a/pkgs/by-name/dr/druid/package.nix
+++ b/pkgs/by-name/dr/druid/package.nix
@@ -20,11 +20,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "apache-druid";
-  version = "31.0.0";
+  version = "31.0.1";
 
   src = fetchurl {
     url = "mirror://apache/druid/${finalAttrs.version}/apache-druid-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-xppAoKNS/qB8WVMwBPxxHbOy5uDGl3IxrCWV1T+YQkE=";
+    hash = "sha256-jCAVjJ+1DDQpCDMk7PRI30j08jE6DNX4mmhwimYVsgQ=";
   };
 
   dontBuild = true;
