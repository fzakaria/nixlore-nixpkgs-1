From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] xwayland-satellite: add getchoo as maintainer
Date: Mon, 14 Oct 2024 14:10:43 +0000
Message-ID: <348543.patch.9d53ad1f9707@nixpkgs.nixlore.dev>
In-Reply-To: <348543@nixpkgs.nixlore.dev>
References: <348543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348543/commits/9d53ad1f97072648259f2db9c14c9d62dfc42934
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwayland-satellite/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xw/xwayland-satellite/package.nix b/pkgs/by-name/xw/xwayland-satellite/package.nix
index 75a98268cf46..7d4348c55295 100644
--- a/pkgs/by-name/xw/xwayland-satellite/package.nix
+++ b/pkgs/by-name/xw/xwayland-satellite/package.nix
@@ -67,6 +67,7 @@ rustPlatform.buildRustPackage {
     maintainers = with lib.maintainers; [
       if-loop69420
       sodiboo
+      getchoo
     ];
     mainProgram = "xwayland-satellite";
     platforms = lib.platforms.linux;
