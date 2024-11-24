From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] redocly: remove compat symlink
Date: Sun, 24 Nov 2024 20:03:15 +0000
Message-ID: <358798.patch.2a6a65035783@nixpkgs.nixlore.dev>
In-Reply-To: <358798@nixpkgs.nixlore.dev>
References: <358798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358798/commits/2a6a65035783f79ccc1ac8271256122dab03d91f
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was scheduled for 24.11.

(cherry picked from commit b6c3e15ee52784dab633c8612dd5f20d3b3f011a)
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
