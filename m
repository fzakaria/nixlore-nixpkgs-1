From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] antares: remove unused input fetchPatch
Date: Tue, 05 Nov 2024 18:36:10 +0000
Message-ID: <353884.patch.aa17d314d0ab@nixpkgs.nixlore.dev>
In-Reply-To: <353884@nixpkgs.nixlore.dev>
References: <353884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353884/commits/aa17d314d0abf7594a1bb2abf130a58c369c0fe0
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antares/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
index 3372ca456e3b..eea89f2ff8dd 100644
--- a/pkgs/by-name/an/antares/package.nix
+++ b/pkgs/by-name/an/antares/package.nix
@@ -4,7 +4,6 @@
   buildNpmPackage,
   electron,
   nodejs,
-  fetchpatch,
 }:
 
 buildNpmPackage rec {
