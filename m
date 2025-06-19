From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ledfx: 2.0.108 -> 2.0.109
Date: Thu, 19 Jun 2025 17:11:55 +0000
Message-ID: <418202.patch.d40a78e1297e@nixpkgs.nixlore.dev>
In-Reply-To: <418202@nixpkgs.nixlore.dev>
References: <418202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418202/commits/d40a78e1297e3e4859ddce137ba7dff0f66522c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/ledfx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/ledfx/package.nix b/pkgs/by-name/le/ledfx/package.nix
index eec01ffeaa81..dd7717cbf6b0 100644
--- a/pkgs/by-name/le/ledfx/package.nix
+++ b/pkgs/by-name/le/ledfx/package.nix
@@ -6,12 +6,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "ledfx";
-  version = "2.0.108";
+  version = "2.0.109";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wfp6u2YIliufjkaLBlLVFw2/dqpHYFAfcow4iyOB2ME=";
+    hash = "sha256-fSb3NBl1bYCfwDkWI7/KeFIVcXTPDKBbLe0sQhneX6A=";
   };
 
   pythonRelaxDeps = true;
