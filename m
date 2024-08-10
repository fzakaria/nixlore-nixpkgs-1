From: "wrocket" <152736998+wrocketdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fix homepage
Date: Sat, 10 Aug 2024 23:10:40 +0000
Message-ID: <333794.patch.cf32f699a8e7@nixpkgs.nixlore.dev>
In-Reply-To: <333794@nixpkgs.nixlore.dev>
References: <333794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333794/commits/cf32f699a8e7ee24f10699e0471a7a6c85e748a9
X-GitHub-Login: wrocketdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/pedro-raccoon-plymouth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/pedro-raccoon-plymouth/default.nix b/pkgs/data/themes/pedro-raccoon-plymouth/default.nix
index 708937bf9ff6..908100b14b88 100644
--- a/pkgs/data/themes/pedro-raccoon-plymouth/default.nix
+++ b/pkgs/data/themes/pedro-raccoon-plymouth/default.nix
@@ -39,7 +39,7 @@ stdenvNoCC.mkDerivation {
     longDescription = ''
       Simple Pedro racoon meme Plymouth theme.
     '';
-    homepage = "https://github.com/storax/plymouth-matrix-theme";
+    homepage = "https://github.com/FilaCo/pedro-raccoon-plymouth";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ wrocket ];
