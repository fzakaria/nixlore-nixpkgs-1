From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.dbt-semantic-interfaces: 0.4.4 -> 0.5.0
Date: Tue, 12 Mar 2024 12:26:01 +0000
Message-ID: <295298.patch.39be8b15ac4d@nixpkgs.nixlore.dev>
In-Reply-To: <295298@nixpkgs.nixlore.dev>
References: <295298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295298/commits/39be8b15ac4d9166b758f3fa749260eb0b00d439
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dbt-labs/dbt-semantic-interfaces/compare/refs/tags/v0.4.4...v0.5.0

Changelog: https://github.com/dbt-labs/dbt-semantic-interfaces/releases/tag/v0.5.0
---
 .../python-modules/dbt-semantic-interfaces/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
index a51cb07f099c..b8ba9a39df67 100644
--- a/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
+++ b/pkgs/development/python-modules/dbt-semantic-interfaces/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "dbt-semantic-interfaces";
-  version = "0.4.4";
+  version = "0.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "dbt-labs";
     repo = "dbt-semantic-interfaces";
     rev = "refs/tags/v${version}";
-    hash = "sha256-uvwcnOKjwxEmA+/QRGSRofpoE4jZzmE02mGSDLINrJw=";
+    hash = "sha256-PDJaJvLWOTuztWRS6PKkWvQ5CJKEaInws3Qs853SUpU=";
   };
 
   nativeBuildInputs = [
