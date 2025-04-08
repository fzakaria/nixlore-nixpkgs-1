From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.uv-dynamic-versioning: 0.6.0 -> 0.8.0
Date: Tue, 08 Apr 2025 16:18:28 +0000
Message-ID: <397167.patch.9c49419752e5@nixpkgs.nixlore.dev>
In-Reply-To: <397167@nixpkgs.nixlore.dev>
References: <397167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397167/commits/9c49419752e5b4c3c6fac2621d2bcda198745c56
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ninoseki/uv-dynamic-versioning/compare/refs/tags/v0.6.0...refs/tags/v0.8.0

Changelog: https://github.com/ninoseki/uv-dynamic-versioning/releases/tag/v0.8.0
---
 .../python-modules/uv-dynamic-versioning/default.nix        | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
index f31733bd045d..450f3df1a06d 100644
--- a/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
+++ b/pkgs/development/python-modules/uv-dynamic-versioning/default.nix
@@ -9,6 +9,7 @@
   # dependencies
   dunamai,
   eval-type-backport,
+  jinja2,
   pydantic,
   returns,
   tomlkit,
@@ -21,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "uv-dynamic-versioning";
-  version = "0.6.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -30,7 +31,7 @@ buildPythonPackage rec {
     tag = "v${version}";
     # Tests perform mock operations on the local repo
     leaveDotGit = true;
-    hash = "sha256-rcvNQ6QrVu2pp1aWTalNK2R7CW/NfFGmu4Dea1EN2ZA=";
+    hash = "sha256-DO10OGij7koV5VYqywRR28pg0sEOAuGpqz1Ksf39MQo=";
   };
 
   build-system = [
@@ -41,6 +42,7 @@ buildPythonPackage rec {
     dunamai
     eval-type-backport
     hatchling
+    jinja2
     pydantic
     returns
     tomlkit
