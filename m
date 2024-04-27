From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] chezmoi: remove jhillyerd as maintainer [orphan]
Date: Sat, 27 Apr 2024 01:24:03 +0000
Message-ID: <307107.patch.da5dcb65f738@nixpkgs.nixlore.dev>
In-Reply-To: <307107@nixpkgs.nixlore.dev>
References: <307107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307107/commits/da5dcb65f7389d01a649297e6d973d55895fe0ce
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since theey did not touch Nixpkgs since 2021-10-04 [1]

[1] https://github.com/NixOS/nixpkgs/issues/290642
---
 pkgs/tools/misc/chezmoi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/chezmoi/default.nix b/pkgs/tools/misc/chezmoi/default.nix
index e5c2e9407c79..7c63f174f35e 100644
--- a/pkgs/tools/misc/chezmoi/default.nix
+++ b/pkgs/tools/misc/chezmoi/default.nix
@@ -38,7 +38,7 @@ buildGoModule rec {
     description = "Manage your dotfiles across multiple machines, securely";
     changelog = "https://github.com/twpayne/chezmoi/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ jhillyerd ];
+    maintainers = with maintainers; [ ];
     mainProgram = "chezmoi";
   };
 }
