From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.denonavr: remove disabled
Date: Sun, 11 May 2025 17:18:13 +0000
Message-ID: <406227.patch.22de14731ce2@nixpkgs.nixlore.dev>
In-Reply-To: <406227@nixpkgs.nixlore.dev>
References: <406227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406227/commits/22de14731ce25b86a5db91d209c6e394423d19d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/denonavr/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/denonavr/default.nix b/pkgs/development/python-modules/denonavr/default.nix
index 9fb1eabd5b81..0692bead753c 100644
--- a/pkgs/development/python-modules/denonavr/default.nix
+++ b/pkgs/development/python-modules/denonavr/default.nix
@@ -10,9 +10,9 @@
   httpx,
   netifaces,
   pytest-asyncio,
-  pytestCheckHook,
   pytest-httpx,
   pytest-timeout,
+  pytestCheckHook,
   pythonOlder,
   setuptools,
 }:
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "1.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "ol-iver";
     repo = "denonavr";
