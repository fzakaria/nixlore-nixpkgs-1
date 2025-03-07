From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.asgineer: add pythonImportsCheck
Date: Fri, 07 Mar 2025 22:54:03 +0000
Message-ID: <388072.patch.144f9b696251@nixpkgs.nixlore.dev>
In-Reply-To: <388072@nixpkgs.nixlore.dev>
References: <388072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388072/commits/144f9b6962513ec35a6cf7e455f882c95f8fcb3f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asgineer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asgineer/default.nix b/pkgs/development/python-modules/asgineer/default.nix
index 9376a12ef360..b824c24f3287 100644
--- a/pkgs/development/python-modules/asgineer/default.nix
+++ b/pkgs/development/python-modules/asgineer/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonImportsCheck = [ "asgineer" ];
+
   meta = with lib; {
     description = "Really thin ASGI web framework";
     homepage = "https://asgineer.readthedocs.io";
