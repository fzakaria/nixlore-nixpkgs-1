From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parrot: 1.6.0-unstable-2024-02-28 -> 1.6.0-unstable-2024-07-12
Date: Sun, 16 Feb 2025 09:25:35 +0000
Message-ID: <382523.patch.052b285f4201@nixpkgs.nixlore.dev>
In-Reply-To: <382523@nixpkgs.nixlore.dev>
References: <382523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382523/commits/052b285f4201a9253fc6e56c9c9e73c1ce5fcefa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/parrot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/parrot/default.nix b/pkgs/applications/audio/parrot/default.nix
index bc0672399b11..7dee1402f30a 100644
--- a/pkgs/applications/audio/parrot/default.nix
+++ b/pkgs/applications/audio/parrot/default.nix
@@ -15,13 +15,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "parrot";
-  version = "1.6.0-unstable-2024-02-28";
+  version = "1.6.0-unstable-2024-07-12";
 
   src = fetchFromGitHub {
     owner = "aquelemiguel";
     repo = "parrot";
-    rev = "fcf933818a5e754f5ad4217aec8bfb16935d7442";
-    hash = "sha256-3YTXIKj1iqCB+tN7/0v1DAaMM6aJiSxBYHO98uK8KFo=";
+    rev = "a6c1e88a1e360d46a91bc536985db87af72245b3";
+    hash = "sha256-to1SVLzw2l06cqsVOopk9KH2UyGgJ4CwWagHxaDrf4Y=";
   };
 
   useFetchCargoVendor = true;
