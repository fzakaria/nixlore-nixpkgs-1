From: "miyu" <tommybice1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/by-name/ni/nixedit/package.nix
Date: Thu, 17 Oct 2024 00:13:28 +0000
Message-ID: <349169.patch.c5b79de63743@nixpkgs.nixlore.dev>
In-Reply-To: <349169@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169/commits/c5b79de63743e8897d7dc9949d3f4319ed41f99c
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <github@dotlambda.de>
---
 pkgs/by-name/ni/nixedit/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
index 877c3ad5c5f0..870c4eb5fa5c 100644
--- a/pkgs/by-name/ni/nixedit/package.nix
+++ b/pkgs/by-name/ni/nixedit/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installCheckPhase = ''
-
     $out/bin/nixedit --help > /dev/null
   '';
 
