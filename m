From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m8c: 1.7.8 -> 1.7.9
Date: Mon, 24 Feb 2025 00:44:58 +0000
Message-ID: <384641.patch.266cdeff26aa@nixpkgs.nixlore.dev>
In-Reply-To: <384641@nixpkgs.nixlore.dev>
References: <384641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384641/commits/266cdeff26aab5f5e86f70e9d722d96e78275cb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/m8/m8c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/m8/m8c/package.nix b/pkgs/by-name/m8/m8c/package.nix
index 78891d527cdb..e0e648c3d40f 100644
--- a/pkgs/by-name/m8/m8c/package.nix
+++ b/pkgs/by-name/m8/m8c/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "m8c";
-  version = "1.7.8";
+  version = "1.7.9";
 
   src = fetchFromGitHub {
     owner = "laamaa";
     repo = "m8c";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kUXNtAO8yUBeBg1NEwk+3jB7lL8ITm5hmXiemTUWbGc=";
+    hash = "sha256-ijPRh/aurquh5JFngtoIBniopfVC67lL2X0M7AxT4SU=";
   };
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
