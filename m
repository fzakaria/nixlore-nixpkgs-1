From: "Mephist0phel3s" <alaskandrifter49@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] Added alsa and jack2 as runtime deps and lib paths for wrapper.
Date: Sat, 11 Jan 2025 17:31:45 +0000
Message-ID: <372991.patch.c7d54fb7fd82@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991/commits/c7d54fb7fd82de4d5f860397e9e458e7e74a55bc
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/electron-wrapper/electron-wrapper.nix     | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix b/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix
index eeb178fcaeda..27f684797e2a 100644
--- a/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix
+++ b/pkgs/applications/networking/instant-messengers/electron-wrapper/electron-wrapper.nix
@@ -10,7 +10,6 @@
 , desktopName ? name
 , url ? "about:blank"
 , description ? "This is a wrapper for Electron"
-, icon ? null
 }:
 
 stdenv.mkDerivation rec {
