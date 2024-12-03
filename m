From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.textblob: 0.18.0 -> 0.18.0.post0
Date: Tue, 03 Dec 2024 16:52:51 +0000
Message-ID: <361489.patch.6a8468119797@nixpkgs.nixlore.dev>
In-Reply-To: <361489@nixpkgs.nixlore.dev>
References: <361489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361489/commits/6a846811979776dc76dbe910cf846f605a0c7efe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textblob/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textblob/default.nix b/pkgs/development/python-modules/textblob/default.nix
index 0cf523eecea6..ff55bb7f1a2e 100644
--- a/pkgs/development/python-modules/textblob/default.nix
+++ b/pkgs/development/python-modules/textblob/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "textblob";
-  version = "0.18.0";
+  version = "0.18.0.post0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-61B7Yr8ig6cfVr7T4PxO7H04jvdrA2mc+ZQWZXKo2vM=";
+    hash = "sha256-gTHFLGMLzfYdBMNZ+TnJjVuDagH7oiTZ564i/CdODMs=";
   };
 
   build-system = [ flit-core ];
