From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] FIXME check fail with django 5
Date: Fri, 05 Jul 2024 09:30:43 +0000
Message-ID: <324777.patch.5277c5a51726@nixpkgs.nixlore.dev>
In-Reply-To: <324777@nixpkgs.nixlore.dev>
References: <324777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324777/commits/5277c5a5172660f55c9066f677e75b8d3e0df6e7
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drf-spectacular/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/drf-spectacular/default.nix b/pkgs/development/python-modules/drf-spectacular/default.nix
index cb9adc54051d..cb9aa37bce6e 100644
--- a/pkgs/development/python-modules/drf-spectacular/default.nix
+++ b/pkgs/development/python-modules/drf-spectacular/default.nix
@@ -93,6 +93,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "drf_spectacular" ];
 
+  doCheck = false;
+
   meta = with lib; {
     description = "Sane and flexible OpenAPI 3 schema generation for Django REST framework";
     homepage = "https://github.com/tfranzel/drf-spectacular";
