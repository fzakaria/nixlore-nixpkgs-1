From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.numpydoc: 1.7.0 -> 1.8.0
Date: Fri, 09 Aug 2024 18:48:25 +0000
Message-ID: <333513.patch.56521039649f@nixpkgs.nixlore.dev>
In-Reply-To: <333513@nixpkgs.nixlore.dev>
References: <333513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333513/commits/56521039649fdab38f9c9f476669cb8cda32b531
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numpydoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numpydoc/default.nix b/pkgs/development/python-modules/numpydoc/default.nix
index bbf4482452d3..d651c5f4fd01 100644
--- a/pkgs/development/python-modules/numpydoc/default.nix
+++ b/pkgs/development/python-modules/numpydoc/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "numpydoc";
-  version = "1.7.0";
+  version = "1.8.0";
   pyproject = true;
 
   disabled = isPy27;
@@ -21,7 +21,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit pname;
     inherit version;
-    hash = "sha256-hm5a5bZQnc+HP8Y4ESD1wxrPE7E1Y2wagdaMFmqV+SE=";
+    hash = "sha256-AiOQq3RkpE+HN/efizHOHTz6S0r3nMqhqsXoNo21h/s=";
   };
 
   postPatch = ''
