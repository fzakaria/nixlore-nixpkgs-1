From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sphinx-intl: 2.2.0 -> 2.3.0
Date: Sun, 10 Nov 2024 19:17:33 +0000
Message-ID: <355044.patch.e826282854ce@nixpkgs.nixlore.dev>
In-Reply-To: <355044@nixpkgs.nixlore.dev>
References: <355044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355044/commits/e826282854ce2396cb9580789c5351d0d47a0ba3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-intl/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-intl/default.nix b/pkgs/development/python-modules/sphinx-intl/default.nix
index 3d17e1256a49..a57b23f6ba73 100644
--- a/pkgs/development/python-modules/sphinx-intl/default.nix
+++ b/pkgs/development/python-modules/sphinx-intl/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "sphinx-intl";
-  version = "2.2.0";
+  version = "2.3.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "sphinx-doc";
     repo = pname;
-    rev = version;
-    hash = "sha256-4sFKrUSk8DqPbEM+Q3cRijXyxRSIdkIEAI/mAmB0wB0=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-j14iZdFBSOHqopJcMYMcQdf3zggRUCzTwcquImhhVpE=";
   };
 
   propagatedBuildInputs = [
