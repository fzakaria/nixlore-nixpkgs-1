From: "0xTheFr34k" <57847472+0xTheFr34k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] exegol: 4.3.9 -> 4.3.10
Date: Tue, 11 Mar 2025 21:10:02 +0000
Message-ID: <389092.patch.1d1e26669a96@nixpkgs.nixlore.dev>
In-Reply-To: <389092@nixpkgs.nixlore.dev>
References: <389092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389092/commits/1d1e26669a96f40164b5466ba81dd11caafb34b0
X-GitHub-Login: 0xTheFr34k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sarah Clark <seclark@nextquestion.net>
---
 pkgs/by-name/ex/exegol/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/exegol/package.nix b/pkgs/by-name/ex/exegol/package.nix
index 260e4af963e5..54c4e9efd4a6 100644
--- a/pkgs/by-name/ex/exegol/package.nix
+++ b/pkgs/by-name/ex/exegol/package.nix
@@ -7,7 +7,7 @@
 python3.pkgs.buildPythonApplication rec {
   pname = "exegol";
   version = "4.3.10";
-  format = "pyproject";
+  pyproject = true;
 
   pythonRelaxDeps = [
     "rich"
