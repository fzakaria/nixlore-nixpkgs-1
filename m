From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pwlf: fix src tag
Date: Sun, 12 Jan 2025 07:38:22 +0000
Message-ID: <373128.patch.2b306c831769@nixpkgs.nixlore.dev>
In-Reply-To: <373128@nixpkgs.nixlore.dev>
References: <373128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373128/commits/2b306c831769a6bb29b202d008487e48694bfea4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cjekel/piecewise_linear_fit_py/issues/121#issuecomment-2585470870
---
 pkgs/development/python-modules/pwlf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pwlf/default.nix b/pkgs/development/python-modules/pwlf/default.nix
index 8f420e45d61e..2e6e4ca8e361 100644
--- a/pkgs/development/python-modules/pwlf/default.nix
+++ b/pkgs/development/python-modules/pwlf/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cjekel";
     repo = "piecewise_linear_fit_py";
-    tag = "v.${version}";
+    tag = "v${version}";
     hash = "sha256-TamFg+bX8QPRjY0HdrYviJRP8VwM7ucDFE2eZz5xNr0=";
   };
 
