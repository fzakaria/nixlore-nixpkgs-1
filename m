From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.aioshelly: 11.2.0 -> 11.2.4 (#335726)
Date: Sun, 25 Aug 2024 14:45:06 +0000
Message-ID: <337258.patch.7153bd42c293@nixpkgs.nixlore.dev>
In-Reply-To: <337258@nixpkgs.nixlore.dev>
References: <337258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337258/commits/7153bd42c29337b91137f151cd96e28dcc2c31c4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/aioshelly/releases/tag/11.2.1
https://github.com/home-assistant-libs/aioshelly/releases/tag/11.2.2
https://github.com/home-assistant-libs/aioshelly/releases/tag/11.2.3
https://github.com/home-assistant-libs/aioshelly/releases/tag/11.2.4
---
 pkgs/development/python-modules/aioshelly/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshelly/default.nix b/pkgs/development/python-modules/aioshelly/default.nix
index 55356c9f47e5..67eb0ae35edf 100644
--- a/pkgs/development/python-modules/aioshelly/default.nix
+++ b/pkgs/development/python-modules/aioshelly/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aioshelly";
-  version = "11.2.0";
+  version = "11.2.4";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "aioshelly";
     rev = "refs/tags/${version}";
-    hash = "sha256-+h7xRKTI5S+NQ0IdC2DJywQRIWUUd1mHti6K7VPhBAc=";
+    hash = "sha256-a2hjK1YA/L5w2fYgWYgyyqTMZ4cOzTRzGzMCu5X35/o=";
   };
 
   build-system = [ setuptools ];
