From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.celery: drop unused dependecy tzdata
Date: Mon, 21 Apr 2025 21:39:36 +0000
Message-ID: <400654.patch.e4cad25ca954@nixpkgs.nixlore.dev>
In-Reply-To: <400654@nixpkgs.nixlore.dev>
References: <400654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400654/commits/e4cad25ca9540e28847ef182bc4dad9d97c8c9ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index d0f322bcfb0b..fcfd5d1ddc60 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -30,7 +30,6 @@
   pythonOlder,
   pyyaml,
   setuptools,
-  tzdata,
   vine,
 }:
 
@@ -56,7 +55,6 @@ buildPythonPackage rec {
     click-repl
     kombu
     python-dateutil
-    tzdata
     vine
   ];
 
