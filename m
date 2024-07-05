From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CODEOWNERS: remove samueldr
Date: Fri, 05 Jul 2024 19:56:28 +0000
Message-ID: <324887.patch.8ca5160be8b6@nixpkgs.nixlore.dev>
In-Reply-To: <324887@nixpkgs.nixlore.dev>
References: <324887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324887/commits/8ca5160be8b678a9b5ef1ebdd2c74555e3654d64
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 831527daf046ab733936999a99ba219e705966bc)
---
 .github/CODEOWNERS | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index efab498fcc5e..cc5cab8462cf 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -112,8 +112,8 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @raitobezarius @ma27
 /nixos/modules/system/boot/loader/systemd-boot      @JulienMalka
 
 # Images and installer media
-/nixos/modules/installer/cd-dvd/            @samueldr
-/nixos/modules/installer/sd-card/           @samueldr
+/nixos/modules/installer/cd-dvd/
+/nixos/modules/installer/sd-card/
 
 # Updaters
 ## update.nix
