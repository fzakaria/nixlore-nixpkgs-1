From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpc: 0.35 -> 0.36
Date: Fri, 11 Dec 2026 19:54:23 +0000
Message-ID: <600984.patch.ef15b6052b8e@nixpkgs.nixlore.dev>
In-Reply-To: <600984@nixpkgs.nixlore.dev>
References: <600984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600984/commits/ef15b6052b8e2a8ef5b283be6ec2ee1d6051c151
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpc/package.nix b/pkgs/by-name/mp/mpc/package.nix
index 6999414d814c..9fc8e403922d 100644
--- a/pkgs/by-name/mp/mpc/package.nix
+++ b/pkgs/by-name/mp/mpc/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mpc";
-  version = "0.35";
+  version = "0.36";
 
   src = fetchFromGitHub {
     owner = "MusicPlayerDaemon";
     repo = "mpc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-oVdnj3nsYvOHcIOgoamLamriuWu9lucWUQtxVmXZabs=";
+    hash = "sha256-IcbaJJKDjeVwNWtNEtkwdcjj2F1dqQkpMvN+Ecsk+ls=";
   };
 
   buildInputs = [
