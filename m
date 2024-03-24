From: "Jonah Bron" <hi@jonah.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] @lolbinarycat's corrections to description attribute usage
Date: Sun, 24 Mar 2024 07:52:41 +0000
Message-ID: <298559.patch.e46140515d5d@nixpkgs.nixlore.dev>
In-Reply-To: <298559@nixpkgs.nixlore.dev>
References: <298559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298559/commits/e46140515d5d4c25f1c0fdf682a5080f1ef0826d
X-GitHub-Login: jonahbron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: lolbinarycat <dogedoge61+github@gmail.com>
---
 pkgs/build-support/nuke-references/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/nuke-references/default.nix b/pkgs/build-support/nuke-references/default.nix
index 6e0c1311b0b6..c3dcf422d897 100644
--- a/pkgs/build-support/nuke-references/default.nix
+++ b/pkgs/build-support/nuke-references/default.nix
@@ -40,7 +40,8 @@ stdenvNoCC.mkDerivation {
   };
 
   meta.mainProgram = "nuke-refs";
-  meta.description = lib.mdDoc ''
+  meta.description = "Replaces all references to the Nix store in the specified files with a non-existent path";
+  meta.longDescription = ''
     The program `nuke-refs` created by this derivation replaces all
     references to the Nix store in the specified files by a non-existant
     path (/nix/store/eeee...).  This is useful for getting rid of
