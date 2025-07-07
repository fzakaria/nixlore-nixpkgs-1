From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dokieli: fix description
Date: Mon, 07 Jul 2025 06:28:32 +0000
Message-ID: <423113.patch.747c0dbbe737@nixpkgs.nixlore.dev>
In-Reply-To: <423113@nixpkgs.nixlore.dev>
References: <423113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423113/commits/747c0dbbe73742e682eeaa2b27048fee325854a9
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokieli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 8794d3bc00d5..e472e39f5b38 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   doDist = false;
 
   meta = {
-    description = "dokieli is a clientside editor for decentralised article publishing, annotations and social interactions";
+    description = "Clientside editor for decentralised article publishing, annotations and social interactions";
     homepage = "https://github.com/linkeddata/dokieli";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
