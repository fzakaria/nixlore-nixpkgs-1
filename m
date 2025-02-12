From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gmic: fix maintainer name and indentation resolving conflicts
Date: Wed, 12 Feb 2025 11:15:54 +0000
Message-ID: <381431.patch.fe0bd7f11507@nixpkgs.nixlore.dev>
In-Reply-To: <381431@nixpkgs.nixlore.dev>
References: <381431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381431/commits/fe0bd7f11507aa71cdad51d09a37941201c5efed
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
index 0a56e72ae815..a7a2f82a4d35 100644
--- a/pkgs/by-name/gm/gmic/package.nix
+++ b/pkgs/by-name/gm/gmic/package.nix
@@ -144,7 +144,11 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open and full-featured framework for image processing";
     mainProgram = "gmic";
     license = lib.licenses.cecill21;
-    maintainers = [ ];
+<<<<<<< HEAD
+    maintainers = [ lib.maintainers.timoteuszelle ];
+=======
+    maintainers = [ lib.maintainers.timoteuszelle ];
+>>>>>>> 14bfcd8b925f (gmic: fix maintainer name and indentation)
     platforms = lib.platforms.unix;
   };
 })
