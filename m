From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ophis: remove AndersonTorres from maintainers
Date: Sun, 22 Sep 2024 23:33:29 +0000
Message-ID: <343825.patch.39878626c4ae@nixpkgs.nixlore.dev>
In-Reply-To: <343825@nixpkgs.nixlore.dev>
References: <343825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343825/commits/39878626c4aef03346c27e8d1083e2aa484de027
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophis/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/ophis/package.nix b/pkgs/by-name/op/ophis/package.nix
index 43febd6002bf..745bf1d3fc16 100644
--- a/pkgs/by-name/op/ophis/package.nix
+++ b/pkgs/by-name/op/ophis/package.nix
@@ -35,7 +35,7 @@ let
       '';
       license = lib.licenses.mit;
       mainProgram = "ophis";
-      maintainers = with lib.maintainers; [ AndersonTorres ];
+      maintainers = with lib.maintainers; [ ];
     };
   };
 in
