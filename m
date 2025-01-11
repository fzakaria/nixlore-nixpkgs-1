From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] s
Date: Sat, 11 Jan 2025 17:31:12 +0000
Message-ID: <372991.patch.46d921bbb751@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/46d921bbb751bb01a52a4acaea557980c53da147
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/WarThunder/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/games/WarThunder/default.nix b/pkgs/games/WarThunder/default.nix
index 9672f0b35d0d..28079d9c0033 100644
--- a/pkgs/games/WarThunder/default.nix
+++ b/pkgs/games/WarThunder/default.nix
@@ -7,9 +7,7 @@ let
 
   text = ''
     #!/bin/bash
-
-    get_store_path() \
-    {dirname "$(dirname "$(readlink -f "$(which launcher)")")"}
+    get_store_path() {dirname "$(dirname "$(readlink -f "$(which launcher)")")";}
     export STORE_PATH=$(get_store_path)
 
 
