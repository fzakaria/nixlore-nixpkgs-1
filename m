From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] hypridle: add johnrtitor as maintainer
Date: Sat, 02 Nov 2024 15:42:24 +0000
Message-ID: <353153.patch.30b1670361af@nixpkgs.nixlore.dev>
In-Reply-To: <353153@nixpkgs.nixlore.dev>
References: <353153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353153/commits/30b1670361affd5308e7c2f0622983c916cb1362
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hypridle/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hy/hypridle/package.nix b/pkgs/by-name/hy/hypridle/package.nix
index 34de210fc5c0..370b99283a4c 100644
--- a/pkgs/by-name/hy/hypridle/package.nix
+++ b/pkgs/by-name/hy/hypridle/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       iogamaster
+      johnrtitor
       khaneliman
     ];
     mainProgram = "hypridle";
