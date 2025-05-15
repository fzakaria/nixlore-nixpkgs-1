From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: 10.10.0 -> 10.11.0
Date: Thu, 15 May 2025 11:07:04 +0000
Message-ID: <407326.patch.c1d86262d9fc@nixpkgs.nixlore.dev>
In-Reply-To: <407326@nixpkgs.nixlore.dev>
References: <407326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407326/commits/c1d86262d9fceac424915fb28a65045d8e2ea5c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/releases/tag/v10.11.0

Signed-off-by: misilelab <misileminecord@gmail.com>
(cherry picked from commit b0c17b788d8e4a5e6c61836fc36f44307e3b6e46)
---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 94ca53a26a36..01950cb9a86e 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -16,8 +16,8 @@ let
       hash = "sha256-z4anrXZEBjldQoam0J1zBxFyCsxtk+nc6ax6xNxKKKc=";
     };
     "10" = {
-      version = "10.10.0";
-      hash = "sha256-+g9ROqgZF2TStrQyQgeIwnDwe0+ZkJm2W7IBDuxwKjA=";
+      version = "10.11.0";
+      hash = "sha256-pp6csHfaQZ1H0Y8d1S4gckWynKxuB2rO2+uL47Gme9c=";
     };
   };
 
