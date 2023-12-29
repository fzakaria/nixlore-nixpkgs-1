From: "Benjamin Manuel" <ben@benmanuel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanata: add support for darwin platforms
Date: Fri, 29 Dec 2023 02:28:22 +0000
Message-ID: <277448.patch.a97fec31a0cc@nixpkgs.nixlore.dev>
In-Reply-To: <277448@nixpkgs.nixlore.dev>
References: <277448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277448/commits/a97fec31a0ccff021e1a46ccbdb94dd7f5baced4
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/kanata/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/kanata/default.nix b/pkgs/tools/system/kanata/default.nix
index 706382d3dd04..7f7a1ae65073 100644
--- a/pkgs/tools/system/kanata/default.nix
+++ b/pkgs/tools/system/kanata/default.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/jtroo/kanata";
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ linj ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
     mainProgram = "kanata";
   };
 }
