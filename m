From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.qtile-bonsai: 0.4.0 -> 0.5.0
Date: Mon, 30 Dec 2024 20:41:07 +0000
Message-ID: <369481.patch.2f11e237682f@nixpkgs.nixlore.dev>
In-Reply-To: <369481@nixpkgs.nixlore.dev>
References: <369481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369481/commits/2f11e237682f116b592c7adff26ea3ba33a9cef0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile-bonsai/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
index d8dbd3a8d680..38f10c885182 100644
--- a/pkgs/development/python-modules/qtile-bonsai/default.nix
+++ b/pkgs/development/python-modules/qtile-bonsai/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "qtile-bonsai";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aravinda0";
     repo = "qtile-bonsai";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-IWy/YEVdZc+UgIKl75ZpOkOIvpS5hCX0ihQenUOuJHo=";
+    tag = "v${version}";
+    hash = "sha256-1wiBrLQDdQGsoZAT5XUzmuloVo90y+GZu1bqPrbQl48=";
   };
 
   build-system = [
