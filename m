From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sblast: 0.7.0 -> 0.7.2
Date: Thu, 27 Mar 2025 05:57:41 +0000
Message-ID: <393620.patch.0601950326a4@nixpkgs.nixlore.dev>
In-Reply-To: <393620@nixpkgs.nixlore.dev>
References: <393620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393620/commits/0601950326a4fa8d830dad43d816f32e02a5c217
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sb/sblast/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sb/sblast/package.nix b/pkgs/by-name/sb/sblast/package.nix
index a9caf85253b0..fa0aa0178359 100644
--- a/pkgs/by-name/sb/sblast/package.nix
+++ b/pkgs/by-name/sb/sblast/package.nix
@@ -11,13 +11,13 @@
 let
   self = buildGoModule rec {
     pname = "sblast";
-    version = "0.7.0";
+    version = "0.7.2";
 
     src = fetchFromGitHub {
       owner = "ugjka";
       repo = "sblast";
       rev = "v${version}";
-      hash = "sha256-+ZeZ2lohAngfljCa/z9yjCKvQwCMEiwzzPFrpAU8lWA=";
+      hash = "sha256-ICSnLfzBoaax3YKa4LiTBQ4zxgDxttxcN4YVLApFH24=";
     };
 
     vendorHash = "sha256-yPwLilMiDR1aSeuk8AEmuYPsHPRWqiByGLwgkdI5t+s=";
@@ -50,8 +50,7 @@ let
     meta = {
       description = "Blast your Linux audio to DLNA receivers";
       homepage = "https://github.com/ugjka/sblast";
-      # license is "MIT+NoAI": <https://github.com/ugjka/sblast/blob/main/LICENSE>
-      license = lib.licenses.unfree;
+      license = lib.licenses.mit;
       mainProgram = "sblast";
       maintainers = with lib.maintainers; [ colinsane ];
       platforms = lib.platforms.linux;
