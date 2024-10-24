From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] hyprland: add khaneliman maintainer
Date: Thu, 24 Oct 2024 04:46:00 +0000
Message-ID: <350847.patch.e01292369de5@nixpkgs.nixlore.dev>
In-Reply-To: <350847@nixpkgs.nixlore.dev>
References: <350847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350847/commits/e01292369de5aae5addbfa8bb620e68165b9874a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 36219143a9fc..3364348a1d58 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -207,6 +207,7 @@ customStdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       fufexan
       johnrtitor
+      khaneliman
       wozeparrot
     ];
     mainProgram = "Hyprland";
