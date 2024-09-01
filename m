From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.truststore: 0.9.1 -> 0.9.2
Date: Sun, 01 Sep 2024 15:19:18 +0000
Message-ID: <338831.patch.ce5aaa9a4e9c@nixpkgs.nixlore.dev>
In-Reply-To: <338831@nixpkgs.nixlore.dev>
References: <338831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338831/commits/ce5aaa9a4e9c5d5af81dd37a003b1c749ae6c3b8
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sethmlarson/truststore/compare/v0.9.1...v0.9.2
---
 pkgs/development/python-modules/truststore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/truststore/default.nix b/pkgs/development/python-modules/truststore/default.nix
index 820d823f8146..a4a6830d83d0 100644
--- a/pkgs/development/python-modules/truststore/default.nix
+++ b/pkgs/development/python-modules/truststore/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "truststore";
-  version = "0.9.1";
+  version = "0.9.2";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "sethmlarson";
     repo = "truststore";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BP88oQ363XFuRMKZqW8wSm1wl5upU+yEgmwktv65JOU=";
+    hash = "sha256-BSJneLxwgnD8IJ8IJM43WhmlII5N3qic96SBquMdMnc=";
   };
 
   build-system = [ flit-core ];
