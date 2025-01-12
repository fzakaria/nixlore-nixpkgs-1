From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vimPlugins.cord-nvim: remove explicit nvimRequireCheck
Date: Sun, 12 Jan 2025 21:09:51 +0000
Message-ID: <373283.patch.4f9026c30b25@nixpkgs.nixlore.dev>
In-Reply-To: <373283@nixpkgs.nixlore.dev>
References: <373283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373283/commits/4f9026c30b2531a57e23a3b40bd0e8b580a5236d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/cord-nvim/default.nix    | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
index 43c0eeb5d9a8..b60067186f3d 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cord-nvim/default.nix
@@ -54,9 +54,6 @@ vimUtils.buildVimPlugin {
     runHook postInstall
   '';
 
-  doInstallCheck = true;
-  nvimRequireCheck = "cord";
-
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [ "--version=branch" ];
