From: "Berk D. Demir" <bdd@mindcast.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _1password-gui: add bdd as maintainer
Date: Tue, 15 Apr 2025 22:21:32 +0000
Message-ID: <399007.patch.0f0cd7b00777@nixpkgs.nixlore.dev>
In-Reply-To: <399007@nixpkgs.nixlore.dev>
References: <399007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399007/commits/0f0cd7b007773b49eed4f72d707a1a89b8cb4438
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password-gui/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
index bf705566c2b3..2e10367ad3d7 100644
--- a/pkgs/applications/misc/1password-gui/default.nix
+++ b/pkgs/applications/misc/1password-gui/default.nix
@@ -37,6 +37,7 @@ let
       timstott
       savannidgerinel
       sebtm
+      bdd
     ];
     platforms = builtins.attrNames sources.${channel};
     mainProgram = "1password";
