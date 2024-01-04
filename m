From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] teleport_11: stop using test.patch
Date: Thu, 04 Jan 2024 21:57:05 +0000
Message-ID: <278787.patch.13936f275ac0@nixpkgs.nixlore.dev>
In-Reply-To: <278787@nixpkgs.nixlore.dev>
References: <278787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278787/commits/13936f275ac031d1a2c30b20508a3fc2b503d9e3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/11/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/teleport/11/default.nix b/pkgs/servers/teleport/11/default.nix
index 3a935b630e72..c461f65af572 100644
--- a/pkgs/servers/teleport/11/default.nix
+++ b/pkgs/servers/teleport/11/default.nix
@@ -13,7 +13,5 @@ callPackage ../generic.nix ({
   extPatches = [
     # https://github.com/NixOS/nixpkgs/issues/120738
     ../tsh.patch
-    # https://github.com/NixOS/nixpkgs/issues/132652
-    ../test.patch
   ];
 } // builtins.removeAttrs args [ "callPackage" ])
