From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] forgejo: 10.0.0 -> 10.0.1
Date: Sat, 08 Feb 2025 21:18:12 +0000
Message-ID: <380461.patch.c6120d98d964@nixpkgs.nixlore.dev>
In-Reply-To: <380461@nixpkgs.nixlore.dev>
References: <380461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380461/commits/c6120d98d964a121bf7a4eb4d9153d908c81b272
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a security release.

https://codeberg.org/forgejo/forgejo/releases/tag/v10.0.1

https://codeberg.org/forgejo/forgejo/src/commit/97f743a89e6e918f66d6297d298d0a44a21aceaa/release-notes-published/10.0.1.md

diff: https://codeberg.org/forgejo/forgejo/compare/v10.0.0...v10.0.1
(cherry picked from commit 523ef8a9d30170f382eb0ef1e93baa9d7a94ff42)
---
 pkgs/by-name/fo/forgejo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index 3d09cde6934a..bfc56b506978 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,7 +1,7 @@
 import ./generic.nix {
-  version = "10.0.0";
-  hash = "sha256-FcXL+lF2B+EUUEbdD31b1pV7GWbYxk6ewljAXuiV8QY=";
-  npmDepsHash = "sha256-YQDTw5CccnR7zJpvvEcmHZ2pLLNGYEg/mvncNYzcYY8=";
+  version = "10.0.1";
+  hash = "sha256-JLy/edAkbsOqQTQqqoyxc0UX9fPnP8HD54IUzcsyGe4=";
+  npmDepsHash = "sha256-e3SE6cu1xCBdoMRqp2Gcjcay/EwjF+bTdPOlpL1STvw=";
   vendorHash = "sha256-fqHwqpIetX2jTAWAonRWqF1tArL7Ik/XXURY51jGOn0=";
   lts = false;
   nixUpdateExtraArgs = [
