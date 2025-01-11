From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] had to remove to get past erroring out, dont care about icon right now. Will fix later, added to TODO
Date: Sat, 11 Jan 2025 17:31:46 +0000
Message-ID: <372991.patch.704c9b8a7d2e@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/704c9b8a7d2e4ec4ec4b268f14308a8457f61ab0
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/electron-wrapper/electron-wrapper.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix b/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix
index 27f684797e2a..79ca061176ee 100644
--- a/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix
+++ b/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation rec {
       --inherit-argv0
 
     # Prepare desktop item
-    # install -Dm644 "${icon}" "$out/share/pixmaps/${pname}.png"
+  
 
     runHook postInstall
   '';
