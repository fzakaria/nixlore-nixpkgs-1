From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] gmic: fix merge conflicts and remove duplicate maintainer line
Date: Wed, 12 Feb 2025 11:15:55 +0000
Message-ID: <381431.patch.7940931c4dae@nixpkgs.nixlore.dev>
In-Reply-To: <381431@nixpkgs.nixlore.dev>
References: <381431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381431/commits/7940931c4daef16d877886d7531ff0be5382eeee
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Removed merge conflict markers
- Removed duplicate maintainer entry in meta section
---
 pkgs/by-name/gm/gmic/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
index a7a2f82a4d35..72a02ff059fa 100644
--- a/pkgs/by-name/gm/gmic/package.nix
+++ b/pkgs/by-name/gm/gmic/package.nix
@@ -144,11 +144,4 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open and full-featured framework for image processing";
     mainProgram = "gmic";
     license = lib.licenses.cecill21;
-<<<<<<< HEAD
     maintainers = [ lib.maintainers.timoteuszelle ];
-=======
-    maintainers = [ lib.maintainers.timoteuszelle ];
->>>>>>> 14bfcd8b925f (gmic: fix maintainer name and indentation)
-    platforms = lib.platforms.unix;
-  };
-})
