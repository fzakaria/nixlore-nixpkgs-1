From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] todo
Date: Wed, 27 Nov 2024 20:55:49 +0000
Message-ID: <359668.patch.99d8008fe5b8@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/99d8008fe5b8d082ee1126e184cb23c053c68de3
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/modules.nix b/lib/modules.nix
index fe3bc0e1b014..0ba0483a207b 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1287,6 +1287,7 @@ let
         mkRenamedOptionModule (getPathForOp "from") (getPathForOp "to")
     else if existsInSpec "original" || existsInSpec "alias" then
       assert (lib.assertMsg (existsInSpec "original" && existsInSpec "alias") "The rename spec provided to doRename must contain `original` and `alias`.");
+      # TODO alias since?
       mkAliasOptionModule (getPathForOp "original") (getPathForOp "alias")
     else if existsInSpec "remove" then
       mkRemovedOptionModule (getPathForOp "remove") extra
