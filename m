From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] cbmc: drop unused fetchurl
Date: Wed, 08 Jan 2025 18:05:09 +0000
Message-ID: <372193.patch.35a8e310367a@nixpkgs.nixlore.dev>
In-Reply-To: <372193@nixpkgs.nixlore.dev>
References: <372193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372193/commits/35a8e310367a95a74eeef709d7ecb0ae2287c6d0
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbmc/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
index 730449c04de2..59c59c031f2c 100644
--- a/pkgs/by-name/cb/cbmc/package.nix
+++ b/pkgs/by-name/cb/cbmc/package.nix
@@ -12,7 +12,6 @@
   perl,
   substituteAll,
   cudd,
-  fetchurl,
   nix-update-script,
 }:
 
