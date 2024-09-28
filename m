From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.stringbrewer: drop explicitly added pythonImportsCheckHook
Date: Sat, 28 Sep 2024 17:23:20 +0000
Message-ID: <345146.patch.19402d25f33b@nixpkgs.nixlore.dev>
In-Reply-To: <345146@nixpkgs.nixlore.dev>
References: <345146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345146/commits/19402d25f33be1b3fdb06bb6a8d584051fedf5c2
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stringbrewer/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/stringbrewer/default.nix b/pkgs/development/python-modules/stringbrewer/default.nix
index 8b79efd7be55..9b5fe137e087 100644
--- a/pkgs/development/python-modules/stringbrewer/default.nix
+++ b/pkgs/development/python-modules/stringbrewer/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   rstr,
   sre-yield,
-  pythonImportsCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -21,7 +20,6 @@ buildPythonPackage rec {
     rstr
     sre-yield
   ];
-  nativeBuildInputs = [ pythonImportsCheckHook ];
 
   # Package has no tests
   doCheck = false;
