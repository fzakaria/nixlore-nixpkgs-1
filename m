From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.moreorless: 0.4.0 -> 0.5.0
Date: Thu, 15 May 2025 03:00:35 +0000
Message-ID: <407235.patch.121fb574b083@nixpkgs.nixlore.dev>
In-Reply-To: <407235@nixpkgs.nixlore.dev>
References: <407235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407235/commits/121fb574b083b3c8ce57be02d3487b7774264385
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moreorless/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/moreorless/default.nix b/pkgs/development/python-modules/moreorless/default.nix
index e0faed09af0a..b5d3d8c3c091 100644
--- a/pkgs/development/python-modules/moreorless/default.nix
+++ b/pkgs/development/python-modules/moreorless/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "moreorless";
-  version = "0.4.0";
+  version = "0.5.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "thatch";
     repo = "moreorless";
     tag = "v${version}";
-    hash = "sha256-N11iqsxMGgzwW2QYeOoHQaR/aDEuoUnnd/2Mc5culN0=";
+    hash = "sha256-VCvvPxDWriaeKeRaj/YbPLPfNL7fipGwCydr6K0HMjc=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
