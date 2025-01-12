From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vimPlugins.sniprun: remove explicit nvimRequireCheck
Date: Sun, 12 Jan 2025 21:09:53 +0000
Message-ID: <373283.patch.287f69e9d514@nixpkgs.nixlore.dev>
In-Reply-To: <373283@nixpkgs.nixlore.dev>
References: <373283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373283/commits/287f69e9d5143d4de4ec08827f1c895e101beb9b
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/sniprun/default.nix       | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
index 8ea4a90ca87f..09d9de3606f4 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/sniprun/default.nix
@@ -57,8 +57,6 @@ vimUtils.buildVimPlugin {
 
   propagatedBuildInputs = [ sniprun-bin ];
 
-  nvimRequireCheck = "sniprun";
-
   passthru = {
     updateScript = nix-update-script {
       attrPath = "vimPlugins.sniprun.sniprun-bin";
