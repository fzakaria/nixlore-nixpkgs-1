From: "tschai-yim" <89387771+tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] obsidian: remove redundant variable
Date: Tue, 30 Jan 2024 09:43:36 +0000
Message-ID: <284971.patch.7a1a3dfd0db9@nixpkgs.nixlore.dev>
In-Reply-To: <284971@nixpkgs.nixlore.dev>
References: <284971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284971/commits/7a1a3dfd0db94dd1a685827e5f977ff4cab9f30d
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/obsidian/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
index 516ed25ca502..2c7572706623 100644
--- a/pkgs/applications/misc/obsidian/default.nix
+++ b/pkgs/applications/misc/obsidian/default.nix
@@ -11,7 +11,6 @@
 , libglvnd
 }:
 let
-  inherit (stdenv.hostPlatform) system;
   pname = "obsidian";
   version = "1.5.3";
   appname = "Obsidian";
