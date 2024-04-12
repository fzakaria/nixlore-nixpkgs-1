From: "Maximilian Marx" <mmarx@wh2.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] webcord: do not set LD_LIBRARY_PATH
Date: Fri, 12 Apr 2024 11:10:22 +0000
Message-ID: <303590.patch.2297fb987673@nixpkgs.nixlore.dev>
In-Reply-To: <303590@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590/commits/2297fb987673edc6f057a78c4963b17a4c00f0a9
X-GitHub-Login: mmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/webcord/default.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/webcord/default.nix b/pkgs/applications/networking/instant-messengers/webcord/default.nix
index 9fb020fc5b1b..aebe2998bd27 100644
--- a/pkgs/applications/networking/instant-messengers/webcord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/webcord/default.nix
@@ -3,9 +3,6 @@
 , fetchFromGitHub
 , copyDesktopItems
 , python3
-, pipewire
-, libpulseaudio
-, libnotify
 , xdg-utils
 , electron_29
 , makeDesktopItem
