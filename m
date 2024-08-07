From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffmpeg_7: 7.0.1 -> 7.0.2
Date: Wed, 07 Aug 2024 16:15:30 +0000
Message-ID: <333021.patch.41c2a080d04d@nixpkgs.nixlore.dev>
In-Reply-To: <333021@nixpkgs.nixlore.dev>
References: <333021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333021/commits/41c2a080d04d2af50200be3658fa65548c212889
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffmpeg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/ffmpeg/default.nix b/pkgs/development/libraries/ffmpeg/default.nix
index 22410168f6f1..15785d24b6aa 100644
--- a/pkgs/development/libraries/ffmpeg/default.nix
+++ b/pkgs/development/libraries/ffmpeg/default.nix
@@ -28,8 +28,8 @@ let
   };
 
   v7 = {
-    version = "7.0.1";
-    hash = "sha256-HiCT6bvLx4zmJ6ffutoimdz5ENQ55CRF64WBT3HeXMA=";
+    version = "7.0.2";
+    hash = "sha256-6bcTxMt0rH/Nso3X7zhrFNkkmWYtxsbUqVQKh25R1Fs=";
   };
 in
 
