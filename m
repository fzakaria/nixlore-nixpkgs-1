From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pytado: Update disabled
Date: Wed, 25 Dec 2024 11:25:24 +0000
Message-ID: <368097.patch.b10cc1ad99b2@nixpkgs.nixlore.dev>
In-Reply-To: <368097@nixpkgs.nixlore.dev>
References: <368097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368097/commits/b10cc1ad99b29171af71041be04e85941a4f9dc9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-tado/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index f456149dc308..67016214374a 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   version = "0.18.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "wmalgadey";
