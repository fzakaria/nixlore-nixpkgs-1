From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celluloid: 0.28 -> 0.29
Date: Fri, 23 May 2025 14:09:55 +0000
Message-ID: <410178.patch.f9e06eb9a5ca@nixpkgs.nixlore.dev>
In-Reply-To: <410178@nixpkgs.nixlore.dev>
References: <410178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410178/commits/f9e06eb9a5caa7ef3bd4a4c3629d63055c0e59a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6e69eb13ea71097936113068a6d58a9f188a0847)
---
 pkgs/by-name/ce/celluloid/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/celluloid/package.nix b/pkgs/by-name/ce/celluloid/package.nix
index 132cc461ccbc..057e6ceb2c57 100644
--- a/pkgs/by-name/ce/celluloid/package.nix
+++ b/pkgs/by-name/ce/celluloid/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "celluloid";
-  version = "0.28";
+  version = "0.29";
 
   src = fetchFromGitHub {
     owner = "celluloid-player";
     repo = "celluloid";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-72t8AVBDvvyf91zR/uXwT/PvNucyjUQFpQUQ5wnekXw=";
+    hash = "sha256-p4jMEM+ikcyVIi7cHm7u0wk9PKD8YJyhRXABgsh/SJc=";
   };
 
   nativeBuildInputs = [
