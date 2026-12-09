From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/35] cosmic-icons: 1.11.0 -> 1.12.0
Date: Wed, 09 Dec 2026 11:20:29 +0000
Message-ID: <599787.patch.b563f35f8d3b@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/b563f35f8d3b6ba0e7f5985f87a59ab8455a4d3b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112029.WnQrtqscAcG5IlHpP5gK0suiQUxwZm62X2kmtTdZ5a0@z>

Diff: https://github.com/pop-os/cosmic-icons/compare/epoch-1.11.0...epoch-1.12.0
(cherry picked from commit ccfd692a3d61d15606b82adf974dd0c823da6314)
---
 pkgs/by-name/co/cosmic-icons/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
index 19cf95c8ba69..cf015724d1f9 100644
--- a/pkgs/by-name/co/cosmic-icons/package.nix
+++ b/pkgs/by-name/co/cosmic-icons/package.nix
@@ -9,7 +9,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cosmic-icons";
-  version = "1.11.0";
+  version = "1.12.0";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
