From: "Gerg-L" <GregLeyda@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] devcontainer: fix build
Date: Wed, 12 Jun 2024 03:42:09 +0000
Message-ID: <319211.patch.0fb423a3b5fc@nixpkgs.nixlore.dev>
In-Reply-To: <319211@nixpkgs.nixlore.dev>
References: <319211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319211/commits/0fb423a3b5fcc4a2f4a41cb5dda7b6c793ffb181
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devcontainer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
index 0267adac9aa5..60e257fdb45f 100644
--- a/pkgs/by-name/de/devcontainer/package.nix
+++ b/pkgs/by-name/de/devcontainer/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     fixup-yarn-lock
     python3
     makeWrapper
+    nodejs
   ];
 
   buildPhase = ''
