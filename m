From: "Atin Bainada" <61903527+atinba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] reaper.maintainers: add atinba
Date: Wed, 18 Dec 2024 18:33:57 +0000
Message-ID: <366251.patch.477ddfe75f87@nixpkgs.nixlore.dev>
In-Reply-To: <366251@nixpkgs.nixlore.dev>
References: <366251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366251/commits/477ddfe75f872682b36f9a23995ae85cbf2d9542
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/reaper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index 4a1bae404d36..f2a4a718bf11 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -104,6 +104,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
     platforms = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
-    maintainers = with maintainers; [ ilian orivej uniquepointer viraptor ];
+    maintainers = with maintainers; [ atinba ilian orivej uniquepointer viraptor ];
   };
 }
