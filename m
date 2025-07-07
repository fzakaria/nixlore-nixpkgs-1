From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dokieli: fix license
Date: Mon, 07 Jul 2025 06:28:33 +0000
Message-ID: <423113.patch.bf9d282c9af8@nixpkgs.nixlore.dev>
In-Reply-To: <423113@nixpkgs.nixlore.dev>
References: <423113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423113/commits/bf9d282c9af8a1b2a9d74b5835cbb7b8eac67bdf
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokieli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index e472e39f5b38..9d029b171d1d 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -63,7 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Clientside editor for decentralised article publishing, annotations and social interactions";
     homepage = "https://github.com/linkeddata/dokieli";
-    license = lib.licenses.mit;
+    license = with lib.licenses; [
+      cc-by-40
+      mit
+    ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ shogo ];
     teams = [ lib.teams.ngi ];
