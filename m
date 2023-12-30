From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] bluetuith: add katexochen as maintainer
Date: Sat, 30 Dec 2023 21:50:45 +0000
Message-ID: <277797.patch.d85188a55098@nixpkgs.nixlore.dev>
In-Reply-To: <277797@nixpkgs.nixlore.dev>
References: <277797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277797/commits/d85188a55098806926ae025f6facee61fa601080
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bluetuith/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bl/bluetuith/package.nix b/pkgs/by-name/bl/bluetuith/package.nix
index c5e123b74885..20eacf1e6c75 100644
--- a/pkgs/by-name/bl/bluetuith/package.nix
+++ b/pkgs/by-name/bl/bluetuith/package.nix
@@ -21,6 +21,6 @@ buildGoModule rec {
     license = licenses.mit;
     platforms = platforms.linux;
     mainProgram = "bluetuith";
-    maintainers = with maintainers; [ thehedgeh0g ];
+    maintainers = with maintainers; [ thehedgeh0g katexochen ];
   };
 }
