From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud28: 28.0.12 -> 28.0.14
Date: Fri, 13 Dec 2024 11:43:59 +0000
Message-ID: <364876.patch.3f6efa874915@nixpkgs.nixlore.dev>
In-Reply-To: <364876@nixpkgs.nixlore.dev>
References: <364876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364876/commits/3f6efa874915540c4bd971ff7ad7c42efc5f97b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nextcloud/server/releases/tag/v28.0.14

Diff: https://github.com/nextcloud/server/compare/v28.0.12...v28.0.14
(cherry picked from commit f3df13265bdfba76d9963a566ae9dc7840a83de4)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 0470608546a2..c82a53cf8c55 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -59,8 +59,8 @@ let
 in
 {
   nextcloud28 = generic {
-    version = "28.0.12";
-    hash = "sha256-KgDKT3mTYPCYf8vIXZmywlj30sz35vfgxMzxehJ/AQU=";
+    version = "28.0.14";
+    hash = "sha256-SpN/GIJIZCbJcD5Z7EspP2Ib6NCAt/hQFvYpkDw68zY=";
     packages = nextcloud28Packages;
   };
 
