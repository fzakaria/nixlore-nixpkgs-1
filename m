From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitkraken: remove inactive maintainers
Date: Wed, 22 Jan 2025 00:07:43 +0000
Message-ID: <375680.patch.94431037e1e5@nixpkgs.nixlore.dev>
In-Reply-To: <375680@nixpkgs.nixlore.dev>
References: <375680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375680/commits/94431037e1e50581b2251f51ab58518ab985c604
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitkraken/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index e81078a768a5..a176ce3d69cd 100644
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
       Rishik-Y
     ];
