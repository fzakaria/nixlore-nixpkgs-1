From: "April Schleck" <april@exclusivelyducks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anystyle-cli: add aschleck as a maintainer
Date: Sat, 31 May 2025 03:51:22 +0000
Message-ID: <412562.patch.3dd3d31c10c1@nixpkgs.nixlore.dev>
In-Reply-To: <412562@nixpkgs.nixlore.dev>
References: <412562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412562/commits/3dd3d31c10c107e46bbe05f35140dc4b19f7f509
X-GitHub-Login: aschleck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/anystyle-cli/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/anystyle-cli/default.nix b/pkgs/tools/misc/anystyle-cli/default.nix
index f5ae642eaeed..959956bb916e 100644
--- a/pkgs/tools/misc/anystyle-cli/default.nix
+++ b/pkgs/tools/misc/anystyle-cli/default.nix
@@ -38,7 +38,10 @@ buildRubyGem rec {
     description = "Command line interface to the AnyStyle Parser and Finder";
     homepage = "https://anystyle.io/";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ shamilton ];
+    maintainers = with maintainers; [
+      aschleck
+      shamilton
+    ];
     mainProgram = "anystyle";
     platforms = platforms.unix;
   };
