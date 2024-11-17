From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] redocly: remove compat symlink
Date: Sun, 17 Nov 2024 15:20:51 +0000
Message-ID: <356732.patch.b6c3e15ee527@nixpkgs.nixlore.dev>
In-Reply-To: <356732@nixpkgs.nixlore.dev>
References: <356732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356732/commits/b6c3e15ee52784dab633c8612dd5f20d3b3f011a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was scheduled for 24.11.
---
 pkgs/by-name/re/redocly/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
index 7eb4b8d0631a..d1986ae940ae 100644
--- a/pkgs/by-name/re/redocly/package.nix
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -37,9 +37,6 @@ buildNpmPackage rec {
       $out/bin/redocly \
       --set-default REDOCLY_TELEMETRY off \
       --set-default REDOCLY_SUPPRESS_UPDATE_NOTICE true
-
-    # Symlink for backwards compatibility. Remove after 24.05.
-    ln -s $out/bin/redocly $out/bin/redocly-cli
   '';
 
   passthru = {
