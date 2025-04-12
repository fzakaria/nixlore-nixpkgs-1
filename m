From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tailwindcss_4: update script add missing ripgrep
Date: Sat, 12 Apr 2025 08:51:42 +0000
Message-ID: <398093.patch.af86ed6d4fbc@nixpkgs.nixlore.dev>
In-Reply-To: <398093@nixpkgs.nixlore.dev>
References: <398093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398093/commits/af86ed6d4fbc7bf80af8d0227ed19c50db2e1a60
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tailwindcss_4/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailwindcss_4/update.sh b/pkgs/by-name/ta/tailwindcss_4/update.sh
index 4de30bbb3bc6..dbb5912c3437 100755
--- a/pkgs/by-name/ta/tailwindcss_4/update.sh
+++ b/pkgs/by-name/ta/tailwindcss_4/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused gawk nix-prefetch common-updater-scripts jq
+#!nix-shell -i bash -p curl gnused gawk nix-prefetch common-updater-scripts jq ripgrep
 
 set -euo pipefail
 
