From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs_2_1: 2.1.15 -> 2.1.16
Date: Thu, 12 Dec 2024 03:19:48 +0000
Message-ID: <364441.patch.2542b275aaab@nixpkgs.nixlore.dev>
In-Reply-To: <364441@nixpkgs.nixlore.dev>
References: <364441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364441/commits/2542b275aaab03cfaaced0495d310cfe79ff0bad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openzfs/zfs/releases/tag/zfs-2.1.16

Diff: https://github.com/openzfs/zfs/compare/zfs-2.1.15...zfs-2.1.16
(cherry picked from commit b7bf4060216fe8bc200ee4f086b2fd600eaf2e53)
---
 pkgs/os-specific/linux/zfs/2_1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_1.nix b/pkgs/os-specific/linux/zfs/2_1.nix
index 885ebca73abb..bc2ada0a901c 100644
--- a/pkgs/os-specific/linux/zfs/2_1.nix
+++ b/pkgs/os-specific/linux/zfs/2_1.nix
@@ -18,9 +18,9 @@ callPackage ./generic.nix args {
 
   # This is a fixed version to the 2.1.x series, move only
   # if the 2.1.x series moves.
-  version = "2.1.15";
+  version = "2.1.16";
 
-  hash = "sha256-zFO8fMbirEOrn5W57rAN7IWY6EIXG8jDXqhP7BWJyiY=";
+  hash = "sha256-egs7paAOdbRAJH4QwIjlK3jAL/le51kDQrdW4deHfAI=";
 
   tests = {
     inherit (nixosTests.zfs) series_2_1;
