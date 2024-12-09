From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mrboom: 0-unstable-2024-07-01 -> 5.5-unstable-2024-10-21
Date: Mon, 09 Dec 2024 16:14:14 +0000
Message-ID: <363627.patch.3737fabfe8c2@nixpkgs.nixlore.dev>
In-Reply-To: <363627@nixpkgs.nixlore.dev>
References: <363627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363627/commits/3737fabfe8c20d8359b193aae5329fe43c16287a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mrboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mrboom.nix b/pkgs/applications/emulators/libretro/cores/mrboom.nix
index dcb6aaecf9ec..a4f9510d564d 100644
--- a/pkgs/applications/emulators/libretro/cores/mrboom.nix
+++ b/pkgs/applications/emulators/libretro/cores/mrboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore rec {
   core = "mrboom";
-  version = "0-unstable-2024-07-01";
+  version = "5.5-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "Javanaise";
     repo = "mrboom-libretro";
-    rev = "22765ce7176d236d846f504318a51c448d2b469b";
-    hash = "sha256-hzdc4PM/EARNEtpeATo4VohXtkeBra6rCz3tdIgBfVw=";
+    rev = "d011acfbdb2d93ed38bd684ccfa0db79bda1c932";
+    hash = "sha256-DjTSrp38MwdEtUZPTgZYEZHWgv48IN1oHkKsVqmOwII=";
     fetchSubmodules = true;
   };
 
