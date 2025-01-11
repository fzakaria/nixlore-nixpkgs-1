From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] s
Date: Sat, 11 Jan 2025 17:31:11 +0000
Message-ID: <372991.patch.67f1bffde748@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/67f1bffde7488d2a12e58b5594eae4f7e69cd03e
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index e3888863768a..9672f0b35d0d 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -9,7 +9,7 @@ let
     #!/bin/bash
 
     get_store_path() \
-    {echo $(dirname "$(dirname "$(dirname "$(readlink -f "$(which launcher)")")")"""}
+    {dirname "$(dirname "$(readlink -f "$(which launcher)")")"}
     export STORE_PATH=$(get_store_path)
 
 
