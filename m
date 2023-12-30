From: "Ferdinand Bachmann" <ferdinand.bachmann@yrlf.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wl-mirror: update description to match upstream description
Date: Sat, 30 Dec 2023 11:57:09 +0000
Message-ID: <277710.patch.73a0ea127b58@nixpkgs.nixlore.dev>
In-Reply-To: <277710@nixpkgs.nixlore.dev>
References: <277710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277710/commits/73a0ea127b58a1242926e42ef13d4b63ad7f48a1
X-GitHub-Login: Ferdi265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/wl-mirror/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/wayland/wl-mirror/default.nix b/pkgs/tools/wayland/wl-mirror/default.nix
index 47a0eef5c98b..a1640a8a0cef 100644
--- a/pkgs/tools/wayland/wl-mirror/default.nix
+++ b/pkgs/tools/wayland/wl-mirror/default.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://github.com/Ferdi265/wl-mirror";
-    description = "Mirrors an output onto a Wayland surface.";
+    description = "A simple Wayland output mirror client";
     license = licenses.gpl3;
     maintainers = with maintainers; [ synthetica twitchyliquid64 ];
     platforms = platforms.linux;
