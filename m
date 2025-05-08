From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.coredis: 4.20.0 -> 4.22.0
Date: Thu, 08 May 2025 17:20:40 +0000
Message-ID: <405304.patch.f6f1ae326135@nixpkgs.nixlore.dev>
In-Reply-To: <405304@nixpkgs.nixlore.dev>
References: <405304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405304/commits/f6f1ae3261354289b247f0a768fd8e136d9f33c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coredis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
index 439612fdf4b3..46a27313612d 100644
--- a/pkgs/development/python-modules/coredis/default.nix
+++ b/pkgs/development/python-modules/coredis/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "coredis";
-  version = "4.20.0";
+  version = "4.22.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "alisaifee";
     repo = pname;
     tag = version;
-    hash = "sha256-N7RQEgpBnXa+xtthySfec1Xw3JHtGCT2ZjmOK7H5B+A=";
+    hash = "sha256-EMiZkKUcVbinWtYimNSQ715PH7pCrXpNKqseLFCu/48=";
   };
 
   postPatch = ''
