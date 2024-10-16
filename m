From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] google-chrome: add `shellcheck`
Date: Wed, 16 Oct 2024 15:15:48 +0000
Message-ID: <349061.patch.a8edf0e6366e@nixpkgs.nixlore.dev>
In-Reply-To: <349061@nixpkgs.nixlore.dev>
References: <349061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349061/commits/a8edf0e6366ef21d40ea52da7d8ecb01eecd069d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 744a8ebe895316972d0d3710eacbbb80fefc6e54)
---
 pkgs/by-name/go/google-chrome/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/google-chrome/update.sh b/pkgs/by-name/go/google-chrome/update.sh
index be24403c3bdf..e7d2988ffe0a 100755
--- a/pkgs/by-name/go/google-chrome/update.sh
+++ b/pkgs/by-name/go/google-chrome/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -I nixpkgs=./. -i bash -p curl jq gawk libossp_uuid libxml2 nix
+# shellcheck shell=bash
 
 set -euo pipefail
 
