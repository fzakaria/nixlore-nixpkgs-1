From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libresplit: update homepage
Date: Wed, 04 Nov 2026 22:27:20 +0000
Message-ID: <583347.patch.200caca9c744@nixpkgs.nixlore.dev>
In-Reply-To: <583347@nixpkgs.nixlore.dev>
References: <583347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583347/commits/200caca9c7447e40249c6239b4411a37347c4f0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libresplit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index 1f9c99b8f7ba..d2b56dc0b8c6 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "strictoverflow" ];
 
   meta = {
-    homepage = "https://github.com/LibreSplitDev/LibreSplit";
+    homepage = "https://libresplit.org";
     description = "Speedrun timer with auto splitting and load removal for Linux";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ fgaz ];
