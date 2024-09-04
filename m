From: "lelgenio" <lelgenio@lelgenio.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] uglify-js: fix update script
Date: Wed, 04 Sep 2024 01:05:30 +0000
Message-ID: <339380.patch.fbf9024093e0@nixpkgs.nixlore.dev>
In-Reply-To: <339380@nixpkgs.nixlore.dev>
References: <339380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339380/commits/fbf9024093e06badb3a6e6f2b143e06b4053408c
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/uglify-js/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ug/uglify-js/update.sh b/pkgs/by-name/ug/uglify-js/update.sh
index a9ebcf39e93b..3c003b6c8694 100755
--- a/pkgs/by-name/ug/uglify-js/update.sh
+++ b/pkgs/by-name/ug/uglify-js/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p ripgrep common-updater-scripts nodejs prefetch-npm-deps jq
+#!nix-shell -i bash -p ripgrep sd common-updater-scripts nodejs prefetch-npm-deps jq
 
 set -xeu -o pipefail
 
