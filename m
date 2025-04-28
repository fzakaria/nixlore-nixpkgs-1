From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: 10.9.0 -> 10.10.0
Date: Mon, 28 Apr 2025 17:25:13 +0000
Message-ID: <402582.patch.7165df87d1c2@nixpkgs.nixlore.dev>
In-Reply-To: <402582@nixpkgs.nixlore.dev>
References: <402582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402582/commits/7165df87d1c2dcca37c02b70768907bac666e0ad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pnpm/pnpm/releases/tag/v10.10.0

Signed-off-by: misilelab <misileminecord@gmail.com>
(cherry picked from commit 08f5bb908c53fb2ee2989a6b46dac2a50eb6e0d8)
---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 991dda967c2e..94ca53a26a36 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -16,8 +16,8 @@ let
       hash = "sha256-z4anrXZEBjldQoam0J1zBxFyCsxtk+nc6ax6xNxKKKc=";
     };
     "10" = {
-      version = "10.9.0";
-      hash = "sha256-6lOrdHrIt5Id5jtC6rGt8CHh/m3tBfYvAIhcwzpGEY0=";
+      version = "10.10.0";
+      hash = "sha256-+g9ROqgZF2TStrQyQgeIwnDwe0+ZkJm2W7IBDuxwKjA=";
     };
   };
 
