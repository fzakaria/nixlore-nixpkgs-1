From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchgit: passthru `tag`
Date: Sat, 04 Jan 2025 01:05:27 +0000
Message-ID: <370768.patch.47d60796dc2d@nixpkgs.nixlore.dev>
In-Reply-To: <370768@nixpkgs.nixlore.dev>
References: <370768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370768/commits/47d60796dc2da619f8d2cd0a509d73636dae1ae1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f50def18fa93a39c408b384906e976901081f70)
---
 pkgs/build-support/fetchgit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
index f2b4726fef09..fd267fe34de8 100644
--- a/pkgs/build-support/fetchgit/default.nix
+++ b/pkgs/build-support/fetchgit/default.nix
@@ -120,6 +120,7 @@ stdenvNoCC.mkDerivation {
 
   passthru = {
     gitRepoUrl = url;
+    inherit tag;
   };
 }
 ))
