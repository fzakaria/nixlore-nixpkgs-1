From: "CharredLee" <gcc2hq@virginia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] add spaces around string args
Date: Sat, 19 Apr 2025 22:44:03 +0000
Message-ID: <400191.patch.b6a11fc4dc16@nixpkgs.nixlore.dev>
In-Reply-To: <400191@nixpkgs.nixlore.dev>
References: <400191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400191/commits/b6a11fc4dc16b470394e169ef8f6e90d701588e6
X-GitHub-Login: 658060
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xgi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xgi/default.nix b/pkgs/development/python-modules/xgi/default.nix
index d8e23d7acf21..fe54bd5dcbb9 100644
--- a/pkgs/development/python-modules/xgi/default.nix
+++ b/pkgs/development/python-modules/xgi/default.nix
@@ -58,7 +58,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     changelog = "https://github.com/xgi-org/xgi/blob/main/CHANGELOG.md#${
-      builtins.replaceStrings ["."] [""] version
+      builtins.replaceStrings [ "." ] [ "" ] version
     }";
     description = "Software for higher-order networks";
     homepage = "https://xgi.readthedocs.io/";
