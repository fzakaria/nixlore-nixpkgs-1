From: "Varun Narravula" <varun@snare.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] armcord: remove placeholder for desktop file
Date: Sun, 04 Aug 2024 20:57:38 +0000
Message-ID: <332334.patch.88e4f38cb52b@nixpkgs.nixlore.dev>
In-Reply-To: <332334@nixpkgs.nixlore.dev>
References: <332334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332334/commits/88e4f38cb52b8a716511dfc4441f01588f28a4d1
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/armcord/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
index 7055a998d1fc..a0db526077e0 100644
--- a/pkgs/applications/networking/instant-messengers/armcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/armcord/default.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     (makeDesktopItem {
       name = "armcord";
       desktopName = "ArmCord";
-      exec = "${placeholder "out"}/bin/armcord %U";
+      exec = "armcord %U";
       icon = "armcord";
       comment = meta.description;
       categories = [ "Network" ];
