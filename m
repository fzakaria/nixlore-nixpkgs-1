From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] lc0: remove hardcoded /build
Date: Fri, 02 Aug 2024 21:19:26 +0000
Message-ID: <331855.patch.8a29b0a2559d@nixpkgs.nixlore.dev>
In-Reply-To: <331855@nixpkgs.nixlore.dev>
References: <331855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331855/commits/8a29b0a2559d55fcf558ab67d1a9bac691882fdc
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lc0/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lc/lc0/package.nix b/pkgs/by-name/lc/lc0/package.nix
index df4a59346f66..9143ef1025d7 100644
--- a/pkgs/by-name/lc/lc0/package.nix
+++ b/pkgs/by-name/lc/lc0/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   patchPhase = ''
     runHook prePatch
 
-    patchShebangs --build /build/source/scripts/*
+    patchShebangs --build scripts/*
 
     runHook postPatch
   '';
