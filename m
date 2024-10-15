From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] google-chrome: add `shellcheck`
Date: Tue, 15 Oct 2024 09:47:09 +0000
Message-ID: <348746.patch.d98bd673b9ef@nixpkgs.nixlore.dev>
In-Reply-To: <348746@nixpkgs.nixlore.dev>
References: <348746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348746/commits/d98bd673b9ef1a64a904d3747a8629a83aa986ea
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
