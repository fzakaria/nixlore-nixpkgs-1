From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rules: 3.4.0 -> 3.5.0
Date: Tue, 03 Sep 2024 02:59:12 +0000
Message-ID: <339154.patch.0ff0150ed413@nixpkgs.nixlore.dev>
In-Reply-To: <339154@nixpkgs.nixlore.dev>
References: <339154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339154/commits/0ff0150ed413943e19f7d0798e917acb4290a880
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rules/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rules/default.nix b/pkgs/development/python-modules/rules/default.nix
index c2ab611d6f9c..81af412a75d6 100644
--- a/pkgs/development/python-modules/rules/default.nix
+++ b/pkgs/development/python-modules/rules/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "rules";
-  version = "3.4.0";
+  version = "3.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dfunckt";
     repo = "django-rules";
-    rev = "v${version}";
-    hash = "sha256-fxLaxjni+0S59vtvKBduR0pYMwJWWBPzR5mnH+j6gVE=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-8Kay2b2uwaI/ml/cPpcj9svoDQI0ptV8tyGeZ76SgZw=";
   };
 
   build-system = [ setuptools ];
