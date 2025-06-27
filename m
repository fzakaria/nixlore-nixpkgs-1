From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.partial-json-parser: 0.2.1.1.post5 -> 0.2.1.1.post6
Date: Fri, 27 Jun 2025 13:38:49 +0000
Message-ID: <420534.patch.1bf62881ec64@nixpkgs.nixlore.dev>
In-Reply-To: <420534@nixpkgs.nixlore.dev>
References: <420534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420534/commits/1bf62881ec64321c05e6476f24d4be16c4ef05a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/partial-json-parser/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/partial-json-parser/default.nix b/pkgs/development/python-modules/partial-json-parser/default.nix
index f356e6e0a312..6125d6a66c18 100644
--- a/pkgs/development/python-modules/partial-json-parser/default.nix
+++ b/pkgs/development/python-modules/partial-json-parser/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "partial-json-parser";
-  version = "0.2.1.1.post5";
+  version = "0.2.1.1.post6";
   pyproject = true;
 
   src = fetchPypi {
     pname = "partial_json_parser";
     inherit version;
-    hash = "sha256-mScQrGfpCzZ5IdUnJ2mJKAQPdxO6fsszuWNx6nrsgso=";
+    hash = "sha256-Q4lraJKWeCJMu+SISmpf6SUd7UswuLfX61aeX+6pOvw=";
   };
 
   build-system = [ pdm-backend ];
