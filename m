From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dbt: relax protobuf
Date: Wed, 16 Oct 2024 22:49:19 +0000
Message-ID: <349155.patch.9c9b5188ee89@nixpkgs.nixlore.dev>
In-Reply-To: <349155@nixpkgs.nixlore.dev>
References: <349155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349155/commits/9c9b5188ee898e9a9cdbd860a681e125bee09806
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-core/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dbt-core/default.nix b/pkgs/development/python-modules/dbt-core/default.nix
index 4388c972c4d6..79a535075457 100644
--- a/pkgs/development/python-modules/dbt-core/default.nix
+++ b/pkgs/development/python-modules/dbt-core/default.nix
@@ -44,6 +44,7 @@ buildPythonPackage rec {
   sourceRoot = "${src.name}/core";
 
   pythonRelaxDeps = [
+    "protobuf"
     "agate"
     "click"
     "dbt-semantic-interfaces"
