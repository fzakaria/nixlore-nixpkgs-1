From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kemai: 0.11.1 -> 98-break-ui
Date: Wed, 16 Apr 2025 11:06:09 +0000
Message-ID: <399171.patch.be3cecf10d37@nixpkgs.nixlore.dev>
In-Reply-To: <399171@nixpkgs.nixlore.dev>
References: <399171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399171/commits/be3cecf10d3707847d83f9fbb35f621527c88c6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kemai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/kemai/default.nix b/pkgs/applications/misc/kemai/default.nix
index 4a26b3b8a74c..43e4fb6a00b3 100644
--- a/pkgs/applications/misc/kemai/default.nix
+++ b/pkgs/applications/misc/kemai/default.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kemai";
-  version = "0.11.1";
+  version = "98-break-ui";
 
   src = fetchFromGitHub {
     owner = "AlexandrePTJ";
     repo = "kemai";
     tag = finalAttrs.version;
-    hash = "sha256-2Cyrd0fKaEHkDaKF8lFwuoLvl6553rp3ET2xLUUrTnk=";
+    hash = "sha256-lO2ZkLGZzPoOIo0xkStvBalsBAVqRG2yZ6gSCEFok1I=";
   };
 
   postPatch = ''
