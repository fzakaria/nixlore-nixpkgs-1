From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monophony: 2.15.0 -> 3.3.0
Date: Sat, 15 Mar 2025 09:37:06 +0000
Message-ID: <390076.patch.c25774f6bf9a@nixpkgs.nixlore.dev>
In-Reply-To: <390076@nixpkgs.nixlore.dev>
References: <390076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390076/commits/c25774f6bf9a57c1b54ed7fc8e8f85ab15711eea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monophony/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
index 2b13dd852402..9ce1ba59f7a4 100644
--- a/pkgs/by-name/mo/monophony/package.nix
+++ b/pkgs/by-name/mo/monophony/package.nix
@@ -12,7 +12,7 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "monophony";
-  version = "2.15.0";
+  version = "3.3.0";
   pyproject = false;
 
   sourceRoot = "${src.name}/source";
@@ -20,7 +20,7 @@ python3Packages.buildPythonApplication rec {
     owner = "zehkira";
     repo = "monophony";
     rev = "v${version}";
-    hash = "sha256-fC+XXOGBpG5pIQW1tCNtQaptBCyLM+YGgsZLjWrMoDA=";
+    hash = "sha256-jopDRf3UXjAEoj3Fwj43Eek1OBmGPbFtOZRbkmVgZTo=";
   };
 
   pythonPath = with python3Packages; [
