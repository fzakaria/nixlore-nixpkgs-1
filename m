From: "Erik" <asd@asd.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] added maintainers
Date: Wed, 31 Jul 2024 09:13:09 +0000
Message-ID: <331233.patch.5ed02b872674@nixpkgs.nixlore.dev>
In-Reply-To: <331233@nixpkgs.nixlore.dev>
References: <331233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331233/commits/5ed02b87267402825c695f5386f1ded5bfbc2948
X-GitHub-Login: erik-sundin-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picom-ftlabs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picom-ftlabs/package.nix b/pkgs/by-name/pi/picom-ftlabs/package.nix
index d12216ff3ed3..f92f4a4dfbcc 100644
--- a/pkgs/by-name/pi/picom-ftlabs/package.nix
+++ b/pkgs/by-name/pi/picom-ftlabs/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.mit;
     homepage = "https://github.com/FT-labs/picom";
-    maintainers = with maintainers; [ertes gepbird twey thiagokokada];
+    maintainers = with maintainers; [eriksundin];
     platforms = platforms.linux;
     mainProgram = "picom";
   };
