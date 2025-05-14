From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdl3-ttf: remove unused input
Date: Wed, 14 May 2025 17:53:03 +0000
Message-ID: <407090.patch.a1e2df332caa@nixpkgs.nixlore.dev>
In-Reply-To: <407090@nixpkgs.nixlore.dev>
References: <407090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407090/commits/a1e2df332caabcf8f5afc4b8c2fdd65e723bc139
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-ttf/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
index 18c554c2e915..dbc58819aaf2 100644
--- a/pkgs/by-name/sd/sdl3-ttf/package.nix
+++ b/pkgs/by-name/sd/sdl3-ttf/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   nix-update-script,
   testers,
   validatePkgConfig,
