From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] awsebcli: remove future, relax packaging
Date: Sun, 18 May 2025 03:08:33 +0000
Message-ID: <408226.patch.b29a9dd28b15@nixpkgs.nixlore.dev>
In-Reply-To: <408226@nixpkgs.nixlore.dev>
References: <408226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408226/commits/b29a9dd28b158fc4bcc5714ff53f4c7904fb55c4
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awsebcli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index efdbfd342a7d..b44116000f49 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -39,6 +39,7 @@ python.pkgs.buildPythonApplication rec {
     "botocore"
     "colorama"
     "pathspec"
+    "packaging"
     "PyYAML"
     "six"
     "termcolor"
@@ -52,7 +53,6 @@ python.pkgs.buildPythonApplication rec {
     colorama
     pathspec
     pyyaml
-    future
     requests
     semantic-version
     setuptools
