From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@enlambda.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arandr: remove domenkozar as maintainer
Date: Thu, 26 Oct 2023 17:51:55 +0000
Message-ID: <263632.patch.690ae1f887dc@nixpkgs.nixlore.dev>
In-Reply-To: <263632@nixpkgs.nixlore.dev>
References: <263632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263632/commits/690ae1f887dc5a4abb99a233560e0f46d0d45e7d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/arandr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
index fd47e357375f..1421b2a028da 100644
--- a/pkgs/tools/X11/arandr/default.nix
+++ b/pkgs/tools/X11/arandr/default.nix
@@ -35,6 +35,6 @@ buildPythonApplication rec {
     homepage = "https://christian.amsuess.com/tools/arandr/";
     description = "A simple visual front end for XRandR";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ domenkozar gepbird ];
+    maintainers = with maintainers; [ gepbird ];
   };
 }
