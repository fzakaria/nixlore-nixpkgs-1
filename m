From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.augmax: unstable-2022-02-19 -> 0.3.1
Date: Tue, 17 Oct 2023 05:20:18 +0000
Message-ID: <261564.patch.c566a3a09596@nixpkgs.nixlore.dev>
In-Reply-To: <261564@nixpkgs.nixlore.dev>
References: <261564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261564/commits/c566a3a095961005f115b72e547e128d33a1a00e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/khdlr/augmax/compare/3e5d85d6921a1e519987d33f226bc13f61e04d04...v0.3.1

Changelog: https://github.com/khdlr/augmax/blob/v0.3.1/CHANGELOG.md
---
 pkgs/development/python-modules/augmax/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/augmax/default.nix b/pkgs/development/python-modules/augmax/default.nix
index 48eb38cad3d2..47a531863ff1 100644
--- a/pkgs/development/python-modules/augmax/default.nix
+++ b/pkgs/development/python-modules/augmax/default.nix
@@ -8,15 +8,14 @@
 
 buildPythonPackage rec {
   pname = "augmax";
-  version = "unstable-2022-02-19";
+  version = "0.3.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "khdlr";
     repo = pname;
-    # augmax does not have releases tagged. See https://github.com/khdlr/augmax/issues/5.
-    rev = "3e5d85d6921a1e519987d33f226bc13f61e04d04";
-    sha256 = "046n43v7161w7najzlbi0443q60436xv24nh1mv23yw6psqqhx5i";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hDNNoE7KVaH3jrXZA4A8f0UoQJPl6KHA3XwMc3Ccohk=";
   };
 
   propagatedBuildInputs = [ einops jax ];
