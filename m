From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.dbt-common: enable tests
Date: Wed, 07 May 2025 01:49:02 +0000
Message-ID: <404807.patch.54c41e39182d@nixpkgs.nixlore.dev>
In-Reply-To: <404807@nixpkgs.nixlore.dev>
References: <404807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404807/commits/54c41e39182d5e05d2b9bdd4a53af9067a9f3740
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/development/python-modules/dbt-common/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index a277623c1c1a..678045fded22 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -70,15 +70,6 @@ buildPythonPackage rec {
     pytest-mock
   ];
 
-  disabledTests = [
-    # Assertion errors (TODO: Notify upstream)
-    "test_create_print_json"
-    "test_events"
-    "test_extra_dict_on_event"
-  ];
-
-  doCheck = false;
-
   pythonImportsCheck = [ "dbt_common" ];
 
   meta = {
