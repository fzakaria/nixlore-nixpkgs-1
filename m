From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.types-lxml: 2024.08.07 -> 2024.09.16
Date: Mon, 16 Sep 2024 22:53:27 +0000
Message-ID: <342415.patch.66fb3dc32ddf@nixpkgs.nixlore.dev>
In-Reply-To: <342415@nixpkgs.nixlore.dev>
References: <342415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342415/commits/66fb3dc32ddfb900536fff10e4b49ff37c3c3960
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-lxml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
index 5f45fd8a4176..85b8b5c331e9 100644
--- a/pkgs/development/python-modules/types-lxml/default.nix
+++ b/pkgs/development/python-modules/types-lxml/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "types-lxml";
-  version = "2024.08.07";
+  version = "2024.09.16";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "abelcheung";
     repo = "types-lxml";
     rev = "refs/tags/${version}";
-    hash = "sha256-odllaOqqVGI/k84cro5YXkhDlUx+BRSe5WWwYWXhCY0=";
+    hash = "sha256-LQqs9wg6kgubY4SygTNQt5YTtF3LsFj7+RkAlcp4SSo=";
   };
 
   build-system = [ pdm-backend ];
