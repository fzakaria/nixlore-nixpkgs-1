From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix accidental whitespace
Date: Sun, 11 Aug 2024 03:20:18 +0000
Message-ID: <333827.patch.665e0551c83a@nixpkgs.nixlore.dev>
In-Reply-To: <333827@nixpkgs.nixlore.dev>
References: <333827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333827/commits/665e0551c83ae193e9f1467c883ccc047da47551
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonDS/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/melonDS/package.nix b/pkgs/by-name/me/melonDS/package.nix
index 50098f25db75..925b6c70e4a0 100644
--- a/pkgs/by-name/me/melonDS/package.nix
+++ b/pkgs/by-name/me/melonDS/package.nix
@@ -2,8 +2,8 @@
   lib,
   SDL2,
   cmake,
-   enet,
-   extra-cmake-modules,
+  enet,
+  extra-cmake-modules,
   fetchFromGitHub,
   libGL,
   libarchive,
