From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_python312Packages.identify:_u=C3=BCdate_disabled?=
Date: Thu, 14 Nov 2024 09:54:18 +0000
Message-ID: <355873.patch.b5d0e590f606@nixpkgs.nixlore.dev>
In-Reply-To: <355873@nixpkgs.nixlore.dev>
References: <355873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355873/commits/b5d0e590f60660589f9c8e457bce03efcef389a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/identify/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/identify/default.nix b/pkgs/development/python-modules/identify/default.nix
index 250b546cf9c5..2de402aef215 100644
--- a/pkgs/development/python-modules/identify/default.nix
+++ b/pkgs/development/python-modules/identify/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   version = "2.6.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "pre-commit";
