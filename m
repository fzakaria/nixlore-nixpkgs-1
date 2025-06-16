From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xdg-desktop-portal-shana: add myself as maintainer
Date: Mon, 16 Jun 2025 01:05:51 +0000
Message-ID: <417107.patch.37ac25e3f9ec@nixpkgs.nixlore.dev>
In-Reply-To: <417107@nixpkgs.nixlore.dev>
References: <417107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417107/commits/37ac25e3f9ecb5b6263fce43f09e33064406b966
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix
index 8b4fa882dc30..b8ee93680d14 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-shana/package.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       samuelefacenda
       Rishik-Y
+      Gliczy
     ];
   };
 })
