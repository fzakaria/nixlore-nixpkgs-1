From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add poperigby
Date: Tue, 23 Jul 2024 04:07:33 +0000
Message-ID: <329327.patch.e55ed5e3949a@nixpkgs.nixlore.dev>
In-Reply-To: <329327@nixpkgs.nixlore.dev>
References: <329327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329327/commits/e55ed5e3949a9a012586d9951911e67b14276e9f
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  | 5 +++++
 pkgs/games/quakespasm/vulkan.nix | 4 +---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 28e1e618bac6..226fa54e4516 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16230,6 +16230,11 @@
     githubId = 4201956;
     name = "pongo1231";
   };
+  PopeRigby = {
+    name = "PopeRigby";
+    github = "poperigby";
+    githubId = 20866468;
+  };
   poptart = {
     email = "poptart@hosakacorp.net";
     github = "terrorbyte";
diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 2f91ff92c0eb..eead5476e415 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -14,7 +14,6 @@
   gzip,
   libvorbis,
   libmad,
-  vulkan-headers,
   vulkan-loader,
   moltenvk,
 }:
@@ -36,7 +35,6 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    vulkan-headers
   ];
 
   buildInputs = [
@@ -80,6 +78,6 @@ stdenv.mkDerivation rec {
     '';
 
     platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ ylh ];
+    maintainers = with maintainers; [ PopeRigby ylh ];
   };
 }
