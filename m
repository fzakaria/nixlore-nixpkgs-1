From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] nix-init: remove curl from nativeBuildInputs
Date: Fri, 08 Nov 2024 05:11:11 +0000
Message-ID: <354399.patch.b3e36f7d7f2b@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/b3e36f7d7f2bf3639dfee7ce82acd39f6c2dbe8a
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-init/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
index 9be2431d5958..d9c22588e42d 100644
--- a/pkgs/by-name/ni/nix-init/package.nix
+++ b/pkgs/by-name/ni/nix-init/package.nix
@@ -40,7 +40,6 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [
-    curl
     installShellFiles
     pkg-config
   ];
