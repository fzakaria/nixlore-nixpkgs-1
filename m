From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] celluloid: 0.28 -> 0.29
Date: Thu, 22 May 2025 09:21:49 +0000
Message-ID: <409685.patch.6e69eb13ea71@nixpkgs.nixlore.dev>
In-Reply-To: <409685@nixpkgs.nixlore.dev>
References: <409685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409685/commits/6e69eb13ea71097936113068a6d58a9f188a0847
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
