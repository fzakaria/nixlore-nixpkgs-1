From: =?utf-8?q?Alc=C3=A9_Lafranque?= <alce@lafranque.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] remove proxmox-auto-install-assistant from all-packages
Date: Sun, 26 May 2024 02:49:34 +0000
Message-ID: <314740.patch.efcc880f988a@nixpkgs.nixlore.dev>
In-Reply-To: <314740@nixpkgs.nixlore.dev>
References: <314740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314740/commits/efcc880f988ac776034f0e46832f3c734aec63e3
X-GitHub-Login: alcelafranque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 722d0c0ca214..acc4b8c93379 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6080,8 +6080,6 @@ with pkgs;
 
   precice-config-visualizer = callPackage ../tools/misc/precice-config-visualizer { };
 
-  proxmox-auto-install-assistant = callPackage ../by-name/pr/proxmox-auto-install-assistant/package.nix { };
-
   proxmox-backup-client = callPackage ../applications/backup/proxmox-backup-client { };
 
   pueue = darwin.apple_sdk_11_0.callPackage ../applications/misc/pueue {
