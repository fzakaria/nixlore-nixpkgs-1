From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.biocommons-seqrepo: fix pythonImportsCheck attribute
Date: Fri, 11 Dec 2026 22:48:41 +0000
Message-ID: <601068.patch.b7eeb6b6f89e@nixpkgs.nixlore.dev>
In-Reply-To: <601068@nixpkgs.nixlore.dev>
References: <601068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601068/commits/b7eeb6b6f89e4ddfa93f2673ad7a071f53eb2753
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/biocommons-seqrepo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/biocommons-seqrepo/default.nix b/pkgs/development/python-modules/biocommons-seqrepo/default.nix
index 9a33cde44fb8..18b7cc64069b 100644
--- a/pkgs/development/python-modules/biocommons-seqrepo/default.nix
+++ b/pkgs/development/python-modules/biocommons-seqrepo/default.nix
@@ -63,7 +63,7 @@ buildPythonPackage (finalAttrs: {
     htslib
   ];
 
-  pythonCheckImports = [ "biocommons.seqrepo" ];
+  pythonImportsCheck = [ "biocommons.seqrepo" ];
 
   nativeCheckInputs = [
     pytestCheckHook
