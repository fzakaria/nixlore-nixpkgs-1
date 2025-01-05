From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] python312Packages.aiostreammagic: 2.8.4 -> 2.8.5 (#355394)
Date: Sun, 05 Jan 2025 16:52:59 +0000
Message-ID: <371183.patch.460fa0e42289@nixpkgs.nixlore.dev>
In-Reply-To: <371183@nixpkgs.nixlore.dev>
References: <371183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371183/commits/460fa0e42289bbb7937b54d60c3a8d9487460e55
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7d2c63edcb0e2f10d0ab04c90fa2b3a97fbef25)
---
 pkgs/development/python-modules/aiostreammagic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiostreammagic/default.nix b/pkgs/development/python-modules/aiostreammagic/default.nix
index cc8f71f1a851..ce01f37d6c59 100644
--- a/pkgs/development/python-modules/aiostreammagic/default.nix
+++ b/pkgs/development/python-modules/aiostreammagic/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "aiostreammagic";
-  version = "2.8.4";
+  version = "2.8.5";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "noahhusby";
     repo = "aiostreammagic";
     rev = "refs/tags/${version}";
-    hash = "sha256-TleCQjx1s8S1YTxh/d1T3oozQAwzPTCurzjLjDCebik=";
+    hash = "sha256-1/9cpdKRr7O4Ji34OSkbBudSedTAt50oGZBc88XNI18=";
   };
 
   pythonRelaxDeps = [ "websockets" ];
