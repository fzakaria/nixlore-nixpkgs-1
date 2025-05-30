From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] dooit-extras: unpin python311
Date: Fri, 30 May 2025 00:10:11 +0000
Message-ID: <412204.patch.94ea5940baeb@nixpkgs.nixlore.dev>
In-Reply-To: <412204@nixpkgs.nixlore.dev>
References: <412204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412204/commits/94ea5940baeb3818b132d1dd920d4e91d68fd9c9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dooit-extras/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/dooit-extras/package.nix b/pkgs/by-name/do/dooit-extras/package.nix
index ec68b74ba121..2d84146d45a6 100644
--- a/pkgs/by-name/do/dooit-extras/package.nix
+++ b/pkgs/by-name/do/dooit-extras/package.nix
@@ -1,13 +1,10 @@
 {
   lib,
   fetchFromGitHub,
-  python311,
+  python3,
   dooit,
   nix-update-script,
 }:
-let
-  python3 = python311;
-in
 python3.pkgs.buildPythonPackage rec {
   pname = "dooit-extras";
   version = "0.2.0";
