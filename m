From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastcore: 1.7.27 -> 1.7.28
Date: Sun, 29 Dec 2024 08:31:59 +0000
Message-ID: <369031.patch.f629377c6a12@nixpkgs.nixlore.dev>
In-Reply-To: <369031@nixpkgs.nixlore.dev>
References: <369031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369031/commits/f629377c6a12aa17fb79908a9ea8a2cf1c70ec13
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fastai/fastcore/compare/None...1.7.28

Changelog: https://github.com/fastai/fastcore/blob/1.7.28/CHANGELOG.md
---
 pkgs/development/python-modules/fastcore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index 452cc4853ce9..80292790230a 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "fastcore";
-  version = "1.7.27";
+  version = "1.7.28";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
