From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice: 8.3.3 -> 9.0.4
Date: Fri, 20 Jun 2025 14:42:00 +0000
Message-ID: <418459.patch.161d93f96c4b@nixpkgs.nixlore.dev>
In-Reply-To: <418459@nixpkgs.nixlore.dev>
References: <418459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418459/commits/161d93f96c4be12c372680f9e992d201e0e6e3bd
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes:
  - https://github.com/ONLYOFFICE/DocumentServer/blob/master/CHANGELOG.md#900
  - https://github.com/ONLYOFFICE/DocumentServer/blob/master/CHANGELOG.md#902
  - https://github.com/ONLYOFFICE/DocumentServer/blob/master/CHANGELOG.md#903
  - https://github.com/ONLYOFFICE/DocumentServer/blob/master/CHANGELOG.md#904
  - https://github.com/ONLYOFFICE/DocumentServer/blob/master/CHANGELOG.md#910
Full changelog: https://github.com/ONLYOFFICE/DocumentServer/compare/v8.3.3...v9.1.0
---
 pkgs/by-name/on/onlyoffice-documentserver/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-documentserver/package.nix b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
index 38a5dfa8978f..2f1bd575f477 100644
--- a/pkgs/by-name/on/onlyoffice-documentserver/package.nix
+++ b/pkgs/by-name/on/onlyoffice-documentserver/package.nix
@@ -16,17 +16,17 @@ let
   # var/www/onlyoffice/documentserver/server/DocService/docservice
   onlyoffice-documentserver = stdenv.mkDerivation rec {
     pname = "onlyoffice-documentserver";
-    version = "8.3.3";
+    version = "9.1.0";
 
     src = fetchurl (
       {
         "aarch64-linux" = {
           url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_arm64.deb";
-          sha256 = "sha256-wF5TdBEpNXeE8SMTmvgjuOp713Vf9gIifsI1yeujuA0=";
+          sha256 = "sha256-QeeJe9pvwjgLrIRv2YuC5CE2EHevGfLP3c+eI6R80I0=";
         };
         "x86_64-linux" = {
           url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${version}/onlyoffice-documentserver_amd64.deb";
-          sha256 = "sha256-zEI9R5AOkE1gMZHL209l6HOh/yfZgmEvMw8+hb9kC+s=";
+          sha256 = "sha256-MmUq6dV4/cDeeC0UL240U+yYcqBsi1vqB0BwPKWoDdc=";
         };
       }
       .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}")
