From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nbxplorer/util/update-common.sh: update nix-shell deps
Date: Fri, 11 Apr 2025 11:45:12 +0000
Message-ID: <397913.patch.8c56b387c836@nixpkgs.nixlore.dev>
In-Reply-To: <397913@nixpkgs.nixlore.dev>
References: <397913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397913/commits/8c56b387c836352db00c1505928cb61c0ab11379
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- dotnet-sdk 6 is marked as insecure
- pkgs attr `nixFlakes` has been removed. Unneded, because stable Nix
  now supports flakes
---
 pkgs/by-name/nb/nbxplorer/util/update-common.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nb/nbxplorer/util/update-common.sh b/pkgs/by-name/nb/nbxplorer/util/update-common.sh
index 1354588a7549..e9b05253c403 100755
--- a/pkgs/by-name/nb/nbxplorer/util/update-common.sh
+++ b/pkgs/by-name/nb/nbxplorer/util/update-common.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p coreutils curl jq common-updater-scripts dotnet-sdk_6 git gnupg nixFlakes
+#!nix-shell -i bash -p coreutils curl jq common-updater-scripts dotnet-sdk_8 git gnupg
 set -euo pipefail
 
 # This script uses the following env vars:
