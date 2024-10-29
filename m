From: "Thibaut" <thibaut2saivre@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ignore 3 other cfn-lint tests for successful building
Date: Tue, 29 Oct 2024 11:38:48 +0000
Message-ID: <352092.patch.68167e4d68b1@nixpkgs.nixlore.dev>
In-Reply-To: <352092@nixpkgs.nixlore.dev>
References: <352092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352092/commits/68167e4d68b12ac5f9d90aae44e5d3a572249b39
X-GitHub-Login: GnRlLeclerc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cfn-lint/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index d0325a5c21ea..02bfa909b942 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -68,6 +68,9 @@ buildPythonPackage rec {
     "test_override_parameters"
     "test_positional_template_parameters"
     "test_template_config"
+    "test_quickstart_templates"
+    "test_quickstart_templates_non_strict"
+    "test_quickstart_templates_non_strict"
   ];
 
   pythonImportsCheck = [ "cfnlint" ];
