From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.python-gvm: 27.10.1 -> 27.11.0
Date: Fri, 11 Dec 2026 15:52:05 +0000
Message-ID: <600860.patch.7b905898a2b3@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/7b905898a2b31f7ba48255eb85281c567bf8c8d3
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-gvm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-gvm/default.nix b/pkgs/development/python-modules/python-gvm/default.nix
index 3490f610e933..1501b82d11fd 100644
--- a/pkgs/development/python-modules/python-gvm/default.nix
+++ b/pkgs/development/python-modules/python-gvm/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-gvm";
-  version = "27.10.1";
+  version = "27.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "greenbone";
     repo = "python-gvm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c8L7RAX9Zdnze9/vIR4bMPEHeRMPSYXxVUUD+vW4N+g=";
+    hash = "sha256-mv53dudLa9yAIQ452xqyjpo4Mql+zppLTzVMM/oEXQo=";
   };
 
   pythonRelaxDeps = [ "defusedxml" ];
