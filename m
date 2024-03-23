From: "Naxdy" <xnaxdy@hydra-development.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pysimplegui: change license to unfree
Date: Sat, 23 Mar 2024 18:08:58 +0000
Message-ID: <298413.patch.91238caafb3e@nixpkgs.nixlore.dev>
In-Reply-To: <298413@nixpkgs.nixlore.dev>
References: <298413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298413/commits/91238caafb3ecf0c91fbb19dbc36da932bfbd443
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysimplegui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysimplegui/default.nix b/pkgs/development/python-modules/pysimplegui/default.nix
index 30e5de7abd8d..a3ec40cc80cf 100644
--- a/pkgs/development/python-modules/pysimplegui/default.nix
+++ b/pkgs/development/python-modules/pysimplegui/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python GUIs for Humans";
     homepage = "https://github.com/PySimpleGUI/PySimpleGUI";
-    license = licenses.lgpl3Plus;
+    license = licenses.unfree;
     maintainers = with maintainers; [ lucasew ];
   };
 }
