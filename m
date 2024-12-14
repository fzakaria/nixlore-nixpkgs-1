From: "Coca" <coca16622@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uiua-unstable: 0.14.0-dev.6 -> 0.14.0-rc.2
Date: Sat, 14 Dec 2024 00:18:05 +0000
Message-ID: <365067.patch.60fd99bdf82b@nixpkgs.nixlore.dev>
In-Reply-To: <365067@nixpkgs.nixlore.dev>
References: <365067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365067/commits/60fd99bdf82b7d1a70b685b89bda1c2de37e32c1
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed `update-unstable.sh` to update to rc versions
---
 pkgs/by-name/ui/uiua/unstable.nix       | 6 +++---
 pkgs/by-name/ui/uiua/update-unstable.sh | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/unstable.nix b/pkgs/by-name/ui/uiua/unstable.nix
index 88af157faf72..edde8a47862c 100644
--- a/pkgs/by-name/ui/uiua/unstable.nix
+++ b/pkgs/by-name/ui/uiua/unstable.nix
@@ -1,7 +1,7 @@
 rec {
-  version = "0.14.0-dev.6";
+  version = "0.14.0-rc.2";
   rev = version;
-  hash = "sha256-YRv4i014xD4d8YN5PuMsa06+7kZgISPBGkKrVLU5ZN0=";
-  cargoHash = "sha256-GYBHaYGmKcV0Gw1I4IWzfmecHwQtb2ys5bMguqfo8S0=";
+  hash = "sha256-8jYoZpzepgqeM3EsyJguoU6LVPE3kywbE20Nz/8/fTQ=";
+  cargoHash = "sha256-5narrhVxM2Yl6hZIfFijxST3jfy5q0ox3Y7v+2VggUE=";
   updateScript = ./update-unstable.sh;
 }
diff --git a/pkgs/by-name/ui/uiua/update-unstable.sh b/pkgs/by-name/ui/uiua/update-unstable.sh
index ed64ae215c64..7dd73b34c3c8 100755
--- a/pkgs/by-name/ui/uiua/update-unstable.sh
+++ b/pkgs/by-name/ui/uiua/update-unstable.sh
@@ -1,4 +1,4 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p nix-update
 
-nix-update --override-filename pkgs/by-name/ui/uiua/unstable.nix uiua-unstable
+nix-update --override-filename pkgs/by-name/ui/uiua/unstable.nix --version unstable uiua-unstable
