From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitkraken: remove inactive maintainers
Date: Wed, 29 Jan 2025 15:58:46 +0000
Message-ID: <377768.patch.70808fe35972@nixpkgs.nixlore.dev>
In-Reply-To: <377768@nixpkgs.nixlore.dev>
References: <377768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377768/commits/70808fe35972d8789f9cf5cc6d2b8d98de8b5d34
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94431037e1e50581b2251f51ab58518ab985c604)
---
 pkgs/by-name/gi/gitkraken/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 3347a8cebbbb..35916d585785 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -87,9 +87,6 @@ let
     license = licenses.unfree;
     platforms = builtins.attrNames srcs;
     maintainers = with maintainers; [
-      xnwdd
-      evanjs
-      arkivm
       nicolas-goudry
     ];
     mainProgram = "gitkraken";
