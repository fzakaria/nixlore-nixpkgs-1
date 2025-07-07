From: "powwu" <hazy@vivaldi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rymdport: add darwin support
Date: Mon, 07 Jul 2025 16:45:52 +0000
Message-ID: <423255.patch.8dd9c0a32b85@nixpkgs.nixlore.dev>
In-Reply-To: <423255@nixpkgs.nixlore.dev>
References: <423255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423255/commits/8dd9c0a32b859159cbb89045951ad7036f40c30b
X-GitHub-Login: powwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/rymdport/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ry/rymdport/package.nix b/pkgs/by-name/ry/rymdport/package.nix
index c45c6a659d4a..597951161ff8 100644
--- a/pkgs/by-name/ry/rymdport/package.nix
+++ b/pkgs/by-name/ry/rymdport/package.nix
@@ -50,7 +50,7 @@ buildGoModule rec {
     changelog = "https://github.com/Jacalz/rymdport/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ dotlambda ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "rymdport";
   };
 }
