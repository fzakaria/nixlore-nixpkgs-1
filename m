From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] turned off copying out icon desktop file, moving function to makeDesktopItem directly
Date: Sat, 11 Jan 2025 17:31:44 +0000
Message-ID: <372991.patch.eb31df854a73@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/eb31df854a73f8bf42495addd8ef944da8aa8911
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/electron-wrapper/electron-wrapper.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix b/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix
index 28bc2c8453e2..eeb178fcaeda 100644
--- a/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix
+++ b/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix
@@ -135,7 +135,7 @@ stdenv.mkDerivation rec {
       --inherit-argv0
 
     # Prepare desktop item
-    install -Dm644 "${icon}" "$out/share/pixmaps/${pname}.png"
+    # install -Dm644 "${icon}" "$out/share/pixmaps/${pname}.png"
 
     runHook postInstall
   '';
