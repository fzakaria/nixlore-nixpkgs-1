From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] sourcehut: scmsrht: remove dontUseSetuptoolsCheck specification
Date: Wed, 19 Feb 2025 21:58:44 +0000
Message-ID: <383487.patch.92f50eebdadd@nixpkgs.nixlore.dev>
In-Reply-To: <383487@nixpkgs.nixlore.dev>
References: <383487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383487/commits/92f50eebdaddc9b19499310abac572b8ab62e217
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptooolsCheckHooks has been removed.
---
 pkgs/applications/version-management/sourcehut/scm.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/scm.nix b/pkgs/applications/version-management/sourcehut/scm.nix
index ea7ba30aa656..cdccbe1a56e6 100644
--- a/pkgs/applications/version-management/sourcehut/scm.nix
+++ b/pkgs/applications/version-management/sourcehut/scm.nix
@@ -37,8 +37,6 @@ buildPythonPackage rec {
     export PKGVER=${version}
   '';
 
-  dontUseSetuptoolsCheck = true;
-
   pythonImportsCheck = [ "scmsrht" ];
 
   meta = with lib; {
