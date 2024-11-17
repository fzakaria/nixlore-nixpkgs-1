From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] i3-rounded: unstable-2021-10-03 -> 4.21.1
Date: Sun, 17 Nov 2024 13:07:55 +0000
Message-ID: <356706.patch.f464a3ab33f2@nixpkgs.nixlore.dev>
In-Reply-To: <356706@nixpkgs.nixlore.dev>
References: <356706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356706/commits/f464a3ab33f2801b4ad724496b0943e74bd63858
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/i3/rounded.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/rounded.nix b/pkgs/applications/window-managers/i3/rounded.nix
index 45e80f7fb1a7..edf5cd74b80e 100644
--- a/pkgs/applications/window-managers/i3/rounded.nix
+++ b/pkgs/applications/window-managers/i3/rounded.nix
@@ -2,7 +2,7 @@
 
 i3.overrideAttrs (oldAttrs: rec {
   pname = "i3-rounded";
-  version = "unstable-2021-10-03";
+  version = "4.21.1";
 
   src = fetchFromGitHub {
     owner = "LinoBigatti";
