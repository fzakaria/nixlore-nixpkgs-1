From: "Kimmo Suominen" <kimmo@suominen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcsh: 6.24.12 -> 6.24.13
Date: Thu, 13 Jun 2024 10:47:05 +0000
Message-ID: <319543.patch.1a3cb5fc1535@nixpkgs.nixlore.dev>
In-Reply-To: <319543@nixpkgs.nixlore.dev>
References: <319543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319543/commits/1a3cb5fc1535a5d803dab11f1e87969ba5e7d5db
X-GitHub-Login: suominen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcsh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tc/tcsh/package.nix b/pkgs/by-name/tc/tcsh/package.nix
index 352f15ce4c78..1db0fb69e7e8 100644
--- a/pkgs/by-name/tc/tcsh/package.nix
+++ b/pkgs/by-name/tc/tcsh/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tcsh";
-  version = "6.24.12";
+  version = "6.24.13";
 
   src = fetchurl {
     url = "mirror://tcsh/tcsh-${finalAttrs.version}.tar.gz";
-    hash = "sha256-4ycM6WZ/1b0qBGaHZZ/PX9ameBMm+Abr1yTx4cnNQYU=";
+    hash = "sha256-HpJ9UunIXRYr+YXyTRPGzO3pvriA2G/sSS7RVIClxxo=";
   };
 
   strictDeps = true;
