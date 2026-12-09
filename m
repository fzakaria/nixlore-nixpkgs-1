From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/35] cosmic-reader: 0-unstable-2026-10-20 -> 0-unstable-2026-11-24
Date: Wed, 09 Dec 2026 11:20:41 +0000
Message-ID: <599787.patch.87455b927b5c@nixpkgs.nixlore.dev>
In-Reply-To: <599787@nixpkgs.nixlore.dev>
References: <599787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599787/commits/87455b927b5ce718beaf635080803772f9ab7049
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112041.LsoxwBvMqvRJqgs1UVHeSPYuG8QC-nkXASm6rmWgQbE@z>

Diff: https://github.com/pop-os/cosmic-reader/compare/208c76f08199c19629efed630ca78aea2149a6e9...34e36871d628cb35db7dcf89d6066593c2568382
(cherry picked from commit 89134e5a1f730be9c02d80880d95bc5e786cc7eb)
---
 pkgs/by-name/co/cosmic-reader/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-reader/package.nix b/pkgs/by-name/co/cosmic-reader/package.nix
index 810ff36908c4..b27ba2d8621f 100644
--- a/pkgs/by-name/co/cosmic-reader/package.nix
+++ b/pkgs/by-name/co/cosmic-reader/package.nix
@@ -19,13 +19,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-reader";
-  version = "0-unstable-2026-10-20";
+  version = "0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "cosmic-reader";
-    rev = "208c76f08199c19629efed630ca78aea2149a6e9";
-    hash = "sha256-GLxwVeQQcqaNHimcCqP/jHN0vna84IzzvqpeZ4Rmu5I=";
+    rev = "34e36871d628cb35db7dcf89d6066593c2568382";
+    hash = "sha256-vKEs0Is2GcLMbLEXeopX1GNJj1waDIjtXksZZh3+3AQ=";
   };
 
   cargoHash = "sha256-DPGpGWzAgdpHp3qzksLtLnfqk+DJsaukdT2ekFFiGaM=";
