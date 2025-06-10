From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm_10: 10.11.1 -> 10.12.1
Date: Tue, 10 Jun 2025 16:18:57 +0000
Message-ID: <415623.patch.3f9dab47bf36@nixpkgs.nixlore.dev>
In-Reply-To: <415623@nixpkgs.nixlore.dev>
References: <415623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415623/commits/3f9dab47bf367b0f9c44dfb29ac393b1eb91e30b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/pnpm/pnpm/releases/tag/v10.12.1
Diff: https://github.com/pnpm/pnpm/compare/v10.11.1...v10.12.1

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit e51aa5d8b84f5c28fc0e9bf10fc7121c890d209d)
---
 pkgs/development/tools/pnpm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 9634a8d857ef..4eb4627e75a2 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -16,8 +16,8 @@ let
       hash = "sha256-z4anrXZEBjldQoam0J1zBxFyCsxtk+nc6ax6xNxKKKc=";
     };
     "10" = {
-      version = "10.11.1";
-      hash = "sha256-IR6ZkBSElcn8MLflg5b37tqD2SQ+t1QH6k+GUPsWH3w=";
+      version = "10.12.1";
+      hash = "sha256-iJusRw7JPMw3ZEiKGda6j5xkitXlCppuS+N2il3jh6M=";
     };
   };
 
