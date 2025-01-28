From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.inference-gym: 0.0.4 -> 0.0.5
Date: Tue, 28 Jan 2025 19:24:06 +0000
Message-ID: <377617.patch.8c852617ee6f@nixpkgs.nixlore.dev>
In-Reply-To: <377617@nixpkgs.nixlore.dev>
References: <377617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377617/commits/8c852617ee6fc19f339bd4d16042fd3a533fea8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/inference-gym/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inference-gym/default.nix b/pkgs/development/python-modules/inference-gym/default.nix
index dd1a854b92c9..315d78dde39d 100644
--- a/pkgs/development/python-modules/inference-gym/default.nix
+++ b/pkgs/development/python-modules/inference-gym/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage rec {
   pname = "inference-gym";
-  version = "0.0.4";
+  version = "0.0.5";
   format = "wheel";
 
   src = fetchPypi {
@@ -14,7 +14,7 @@ buildPythonPackage rec {
     pname = "inference_gym";
     dist = "py3";
     python = "py3";
-    hash = "sha256-bpi/IB8PuLPIKoTjmBeVl/4XGvE/yyG8WYxNqNcruvE=";
+    hash = "sha256-E3lNgCZIObPBkl0PWACUG19XOiCOh1+N/sUFHQyA/wE=";
   };
 
   pythonImportsCheck = [ "inference_gym" ];
