From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packates.ga4gh: fix pythonImportsCheck attribute
Date: Fri, 11 Dec 2026 22:48:40 +0000
Message-ID: <601068.patch.7798b62f84c8@nixpkgs.nixlore.dev>
In-Reply-To: <601068@nixpkgs.nixlore.dev>
References: <601068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601068/commits/7798b62f84c87ae1d22601294c465ed616b70a6a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ga4gh/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ga4gh/default.nix b/pkgs/development/python-modules/ga4gh/default.nix
index 17b26b8b98e7..5e7eaba69130 100644
--- a/pkgs/development/python-modules/ga4gh/default.nix
+++ b/pkgs/development/python-modules/ga4gh/default.nix
@@ -56,7 +56,7 @@ buildPythonPackage (finalAttrs: {
     pyyaml
   ];
 
-  pythonCheckImports = [ "ga4gh.vrs" ];
+  pythonImportsCheck = [ "ga4gh.vrs" ];
 
   meta = {
     changelog = "https://github.com/ga4gh/vrs-python/releases/tag/${finalAttrs.src.tag}";
