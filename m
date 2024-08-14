From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.saneyaml: add changelog to meta
Date: Wed, 14 Aug 2024 15:58:29 +0000
Message-ID: <334652.patch.e504dff21e10@nixpkgs.nixlore.dev>
In-Reply-To: <334652@nixpkgs.nixlore.dev>
References: <334652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334652/commits/e504dff21e106af8f2b5ca4ea38c3c6372b7f61d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/saneyaml/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/saneyaml/default.nix b/pkgs/development/python-modules/saneyaml/default.nix
index b9f98b3b2e08..761bde70f06b 100644
--- a/pkgs/development/python-modules/saneyaml/default.nix
+++ b/pkgs/development/python-modules/saneyaml/default.nix
@@ -6,6 +6,7 @@
   pyyaml,
   pytestCheckHook,
 }:
+
 buildPythonPackage rec {
   pname = "saneyaml";
   version = "0.6.1";
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "PyYaml wrapper with sane behaviour to read and write readable YAML safely";
     homepage = "https://github.com/nexB/saneyaml";
+    changelog = "https://github.com/aboutcode-org/saneyaml/blob/v${version}/CHANGELOG.rst";
     license = licenses.asl20;
     maintainers = [ ];
   };
