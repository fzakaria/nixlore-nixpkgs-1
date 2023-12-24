From: "Jeremy Baxter" <jtbx@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waybar: remove jtbx from maintainers
Date: Sun, 24 Dec 2023 02:17:57 +0000
Message-ID: <276405.patch.3b28ee0f3b67@nixpkgs.nixlore.dev>
In-Reply-To: <276405@nixpkgs.nixlore.dev>
References: <276405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276405/commits/3b28ee0f3b67502a542991941c1561274ee0bb13
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/waybar/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
index e82e7a266fb7..e0e319f2d40a 100644
--- a/pkgs/applications/misc/waybar/default.nix
+++ b/pkgs/applications/misc/waybar/default.nix
@@ -180,7 +180,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "waybar";
     maintainers = with lib.maintainers; [
       FlorianFranzen
-      jtbx
       lovesegfault
       minijackson
       rodrgz
