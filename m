From: "PacificViking" <32098177+PacificViking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Fix trailing whitespace in package.nix
Date: Mon, 01 Jan 2024 18:35:07 +0000
Message-ID: <278114.patch.265c2d8fd89e@nixpkgs.nixlore.dev>
In-Reply-To: <278114@nixpkgs.nixlore.dev>
References: <278114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278114/commits/265c2d8fd89ea7db2efe0ba6211efe782f6c3826
X-GitHub-Login: PacificViking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprevents/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hy/hyprevents/package.nix b/pkgs/by-name/hy/hyprevents/package.nix
index 8eb90e87c6a8..506bf7ddb698 100644
--- a/pkgs/by-name/hy/hyprevents/package.nix
+++ b/pkgs/by-name/hy/hyprevents/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation {
   makeFlags = [
     "PREFIX=$(out)"
   ];
-  
+
   postInstall = ''
     wrapProgram "$out/bin/hyprevents" \
       --prefix PATH : "$out/bin:${lib.makeBinPath [ hyprland ]}"
