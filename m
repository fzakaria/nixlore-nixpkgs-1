From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] linux_latest-libre: 19624 -> 19631
Date: Thu, 12 Sep 2024 16:45:26 +0000
Message-ID: <341415.patch.cd70dfe3f839@nixpkgs.nixlore.dev>
In-Reply-To: <341415@nixpkgs.nixlore.dev>
References: <341415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341415/commits/cd70dfe3f839de395ff91426481dd057a246a6e3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e05f91dc7b4953b0c205f96727ee143bdfb029b3)
---
 pkgs/os-specific/linux/kernel/linux-libre.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-libre.nix b/pkgs/os-specific/linux/kernel/linux-libre.nix
index a2ab4a5cbe8a..e4a67262485a 100644
--- a/pkgs/os-specific/linux/kernel/linux-libre.nix
+++ b/pkgs/os-specific/linux/kernel/linux-libre.nix
@@ -1,8 +1,8 @@
 { stdenv, lib, fetchsvn, linux
 , scripts ? fetchsvn {
     url = "https://www.fsfla.org/svn/fsfla/software/linux-libre/releases/branches/";
-    rev = "19624";
-    sha256 = "0q3kg7dqvsiar3m70mvmn6bkkm4k1zn4fbh5r8ynib753wlhf504";
+    rev = "19631";
+    sha256 = "0hydmrdwqrrmrnk6r583m7c2hq1k68c9c8yqjc0bd6q4x7ys32ci";
   }
 , ...
 }:
