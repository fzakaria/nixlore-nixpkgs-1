From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psycopg2-binary: Fix pname spelling
Date: Fri, 30 Aug 2024 03:25:58 +0000
Message-ID: <338307.patch.93ff3f6b7676@nixpkgs.nixlore.dev>
In-Reply-To: <338307@nixpkgs.nixlore.dev>
References: <338307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338307/commits/93ff3f6b7676ff3c8792cfa2c52eefbf3e18bb96
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md                  | 2 +-
 pkgs/development/python-modules/psycopg2-binary/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 833ff45c746e..8d37b9c7b39b 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -368,7 +368,7 @@ In nixpkgs this is used to package Python packages with split binary/source dist
 
 ```nix
 mkPythonMetaPackage {
-  pname = "pscycopg2-binary";
+  pname = "psycopg2-binary";
   inherit (psycopg2) optional-dependencies version;
   dependencies = [ psycopg2 ];
   meta = {
diff --git a/pkgs/development/python-modules/psycopg2-binary/default.nix b/pkgs/development/python-modules/psycopg2-binary/default.nix
index bf6afbfa845c..f0691a2c601b 100644
--- a/pkgs/development/python-modules/psycopg2-binary/default.nix
+++ b/pkgs/development/python-modules/psycopg2-binary/default.nix
@@ -3,7 +3,7 @@
   psycopg2,
 }:
 mkPythonMetaPackage {
-  pname = "pscycopg2-binary";
+  pname = "psycopg2-binary";
   inherit (psycopg2) version;
   dependencies = [ psycopg2 ];
   optional-dependencies = psycopg2.optional-dependencies or { };
