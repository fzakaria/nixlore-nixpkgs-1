From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] handbrake: set strictDeps as true
Date: Wed, 03 Jul 2024 21:29:21 +0000
Message-ID: <324418.patch.bdb7c078e7a5@nixpkgs.nixlore.dev>
In-Reply-To: <324418@nixpkgs.nixlore.dev>
References: <324418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324418/commits/bdb7c078e7a5f1c9226ab1266f2fe840be675206
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handbrake/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ha/handbrake/package.nix b/pkgs/by-name/ha/handbrake/package.nix
index f26a2cc1f5aa..33faeb52f4ac 100644
--- a/pkgs/by-name/ha/handbrake/package.nix
+++ b/pkgs/by-name/ha/handbrake/package.nix
@@ -216,6 +216,7 @@ let
     dontUseNinjaBuild = true;
     dontUseNinjaInstall = true;
 
+    strictDeps = true;
 
     postPatch = lib.concatStringsSep "\n" ([
       ''
