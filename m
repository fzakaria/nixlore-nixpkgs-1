From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.repocheck: 2015-08-05 -> 1.0.0
Date: Sun, 03 Nov 2024 04:12:40 +0000
Message-ID: <353274.patch.7cb3d249b3ce@nixpkgs.nixlore.dev>
In-Reply-To: <353274@nixpkgs.nixlore.dev>
References: <353274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353274/commits/7cb3d249b3cee3b2b8d15c700c2d686442fbbaa4
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kynikos/repocheck/compare/ee48d0e88d3f5814d24a8d1f22d5d83732824688...v1.0.0
---
 pkgs/development/python-modules/repocheck/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/repocheck/default.nix b/pkgs/development/python-modules/repocheck/default.nix
index d5df17ae89fd..36cb829f3862 100644
--- a/pkgs/development/python-modules/repocheck/default.nix
+++ b/pkgs/development/python-modules/repocheck/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage rec {
   pname = "repocheck";
-  version = "2015-08-05";
+  version = "1.0.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
