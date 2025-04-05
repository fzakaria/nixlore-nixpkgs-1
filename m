From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pytado: update disabled
Date: Sat, 05 Apr 2025 11:06:35 +0000
Message-ID: <396293.patch.5615e33c7db6@nixpkgs.nixlore.dev>
In-Reply-To: <396293@nixpkgs.nixlore.dev>
References: <396293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396293/commits/5615e33c7db64b1cf0e40c2518bac3bc1ef17d97
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-tado/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index 4f5e6b14ad6d..09d6995bd9b1 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   version = "0.18.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.5";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "wmalgadey";
