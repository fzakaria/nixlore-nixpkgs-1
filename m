From: "jacobi petrucciani" <j@cobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gamble: 0.13 -> 0.14.0
Date: Sun, 04 Aug 2024 16:09:59 +0000
Message-ID: <332279.patch.160b173705f3@nixpkgs.nixlore.dev>
In-Reply-To: <332279@nixpkgs.nixlore.dev>
References: <332279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332279/commits/160b173705f3f5686a9a2058ec16e8ce1e1229e5
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gamble/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gamble/default.nix b/pkgs/development/python-modules/gamble/default.nix
index 088e253def72..4f39dd06556b 100644
--- a/pkgs/development/python-modules/gamble/default.nix
+++ b/pkgs/development/python-modules/gamble/default.nix
@@ -9,16 +9,16 @@
 
 buildPythonPackage rec {
   pname = "gamble";
-  version = "0.13";
+  version = "0.14.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "jpetrucciani";
     repo = "gamble";
     rev = "refs/tags/${version}";
-    hash = "sha256-eHosY/JfJr317S7WI8phy7DNHf3cZzs6c5MMfw7yzAE=";
+    hash = "sha256-vzaY5gJ0Ou2ArUJ0kuTWzTeLfiRDhUt/Hxpns9rFiDk=";
   };
 
   build-system = [ poetry-core ];
