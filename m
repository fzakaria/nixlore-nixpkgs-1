From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dash-bootstrap-templates: 1.3.0 -> 2.1.0
Date: Wed, 18 Jun 2025 10:15:55 +0000
Message-ID: <417796.patch.eb22903418cc@nixpkgs.nixlore.dev>
In-Reply-To: <417796@nixpkgs.nixlore.dev>
References: <417796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417796/commits/eb22903418cc8c5525ffeefcc09669ccbd1a4b15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dash-bootstrap-templates/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dash-bootstrap-templates/default.nix b/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
index 29457bf57494..416db04809a8 100644
--- a/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
+++ b/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "dash-bootstrap-templates";
-  version = "1.3.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AnnMarieW";
     repo = "dash-bootstrap-templates";
-    rev = "V${version}";
-    hash = "sha256-dbXqqncxfIZ6traVQ2a/2E1Co4MVdoiU8ox6nBnqviE=";
+    tag = "V${version}";
+    hash = "sha256-B7iyN4sJA6DmoLf3DpFEONDe5tUd4cBlDIH4E7JtULk=";
   };
   build-system = [
     setuptools
@@ -39,7 +39,7 @@ buildPythonPackage rec {
   meta = {
     description = "A collection of 52 Plotly figure templates with a Bootstrap theme";
     homepage = "https://github.com/AnnMarieW/dash-bootstrap-templates";
-    changelog = "https://github.com/AnnMarieW/dash-bootstrap-templates/releases/tag/V${version}";
+    changelog = "https://github.com/AnnMarieW/dash-bootstrap-templates/releases/tag/V${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ flokli ];
   };
