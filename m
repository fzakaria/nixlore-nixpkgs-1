From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python312Packages.pyzx: drop pythonRelaxDepsHook
Date: Sat, 14 Sep 2024 14:04:27 +0000
Message-ID: <341842.patch.cf96f76cf4e0@nixpkgs.nixlore.dev>
In-Reply-To: <341842@nixpkgs.nixlore.dev>
References: <341842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341842/commits/cf96f76cf4e0992ea39f468c767ed64e22dacf0c
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzx/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyzx/default.nix b/pkgs/development/python-modules/pyzx/default.nix
index a391f26a3139..d39d2b48ef24 100644
--- a/pkgs/development/python-modules/pyzx/default.nix
+++ b/pkgs/development/python-modules/pyzx/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  pythonRelaxDepsHook,
   pytestCheckHook,
   setuptools,
   ipywidgets,
