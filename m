From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] ion-3: update homepage
Date: Sat, 04 Jan 2025 18:27:14 +0000
Message-ID: <370930.patch.b2a5bce07f99@nixpkgs.nixlore.dev>
In-Reply-To: <370930@nixpkgs.nixlore.dev>
References: <370930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370930/commits/b2a5bce07f99a3ff3fb03d4a3809e4e1b6a8ca10
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/ion-3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/ion-3/default.nix b/pkgs/applications/window-managers/ion-3/default.nix
index 3ab12933a18b..451e243b163b 100644
--- a/pkgs/applications/window-managers/ion-3/default.nix
+++ b/pkgs/applications/window-managers/ion-3/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Tiling tabbed window manager designed with keyboard users in mind";
-    homepage = "https://modeemi.fi/~tuomov/ion";
+    homepage = "https://tuomov.iki.fi/software/ion/";
     platforms = with platforms; linux;
     license = licenses.lgpl21;
     maintainers = [ ];
