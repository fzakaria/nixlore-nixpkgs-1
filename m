From: "Shaw Vrana" <shaw@vranix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdm-backend: 2.3.3 -> 2.4.2
Date: Tue, 22 Oct 2024 20:55:17 +0000
Message-ID: <350546.patch.79e9c9e22634@nixpkgs.nixlore.dev>
In-Reply-To: <350546@nixpkgs.nixlore.dev>
References: <350546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350546/commits/79e9c9e22634bb1c731e187fc4fe79610c70275c
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves 350523
---
 pkgs/development/python-modules/pdm-backend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pdm-backend/default.nix b/pkgs/development/python-modules/pdm-backend/default.nix
index 536b8a98a296..6ad1498dcca6 100644
--- a/pkgs/development/python-modules/pdm-backend/default.nix
+++ b/pkgs/development/python-modules/pdm-backend/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "pdm-backend";
-  version = "2.3.3";
+  version = "2.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdm-project";
     repo = "pdm-backend";
     rev = "refs/tags/${version}";
-    hash = "sha256-gM8Sx6nMiq84e3sLJn35shF2jy6Ce1qPlERi2XpS89k=";
+    hash = "sha256-kCOoFSRbi8FlLDZeL3qIMylprhWLapMEPpT/tvWzcb0=";
   };
 
   env.PDM_BUILD_SCM_VERSION = version;
