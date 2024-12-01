From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cashews: 7.3.1 -> 7.4.0
Date: Sun, 01 Dec 2024 06:03:29 +0000
Message-ID: <360679.patch.88492ebb5eb3@nixpkgs.nixlore.dev>
In-Reply-To: <360679@nixpkgs.nixlore.dev>
References: <360679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360679/commits/88492ebb5eb35b654b8570ea7ff218bc72ee527b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Krukov/cashews/compare/refs/tags/7.3.1...7.4.0

Changelog: https://github.com/Krukov/cashews/releases/tag/7.4.0
---
 pkgs/development/python-modules/cashews/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cashews/default.nix b/pkgs/development/python-modules/cashews/default.nix
index 3b9166d70096..af46805d3021 100644
--- a/pkgs/development/python-modules/cashews/default.nix
+++ b/pkgs/development/python-modules/cashews/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "cashews";
-  version = "7.3.1";
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Krukov";
     repo = "cashews";
-    rev = "refs/tags/${version}";
-    hash = "sha256-GS6QnWCVUgxj5uiH13jUDvRBadAB0xcZd4pb0+4q6gk=";
+    tag = version;
+    hash = "sha256-rLKaKTw7g3gpDACKZADaLiq2n5vxE/Rlsg4YKfWdFSY=";
   };
 
   build-system = [ setuptools ];
