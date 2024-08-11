From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix ordering
Date: Sun, 11 Aug 2024 03:20:17 +0000
Message-ID: <333827.patch.d0afa7dac655@nixpkgs.nixlore.dev>
In-Reply-To: <333827@nixpkgs.nixlore.dev>
References: <333827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333827/commits/d0afa7dac655d8adcb688a4fdfec3aeb5bba34ec
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/me/melonDS/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index 7a839de2860e..50098f25db75 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -2,8 +2,8 @@
   lib,
   SDL2,
   cmake,
-  extra-cmake-modules,
-  enet,
+   enet,
+   extra-cmake-modules,
   fetchFromGitHub,
   libGL,
   libarchive,
