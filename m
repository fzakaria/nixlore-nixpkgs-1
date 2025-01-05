From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymatting: migrate to git tag
Date: Sun, 05 Jan 2025 12:25:10 +0000
Message-ID: <371112.patch.57c87c818dc8@nixpkgs.nixlore.dev>
In-Reply-To: <371112@nixpkgs.nixlore.dev>
References: <371112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371112/commits/57c87c818dc81b092df863b3d5d187dc0f807c51
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymatting/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymatting/default.nix b/pkgs/development/python-modules/pymatting/default.nix
index 5d67894b4929..7f65640f012b 100644
--- a/pkgs/development/python-modules/pymatting/default.nix
+++ b/pkgs/development/python-modules/pymatting/default.nix
@@ -22,8 +22,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pymatting";
     repo = "pymatting";
-    # https://github.com/pymatting/pymatting/issues/92
-    rev = "afd2dec073cb08b8119300feec18c179a9d436f3";
+    tag = "v${version}";
     hash = "sha256-AzdhRZgcT+gfLPZYKJLQUW7uLyXoRy6SP2raHWd9XUY=";
   };
 
