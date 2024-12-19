From: "Nabeen Tiwaree" <nabeen0x01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/by-name/rw/rwalk/package.nix
Date: Thu, 19 Dec 2024 16:15:25 +0000
Message-ID: <366586.patch.3520763800a4@nixpkgs.nixlore.dev>
In-Reply-To: <366586@nixpkgs.nixlore.dev>
References: <366586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366586/commits/3520763800a4766c2c800985d39f1634b460699a
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/rw/rwalk/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/rw/rwalk/package.nix b/pkgs/by-name/rw/rwalk/package.nix
index 72ea23c1fadc..e76362f508c8 100644
--- a/pkgs/by-name/rw/rwalk/package.nix
+++ b/pkgs/by-name/rw/rwalk/package.nix
@@ -19,13 +19,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-rEecl8KdPqPreCRq8CZCBfpedInYD7+gfCwCst+VS90=";
   };
 
-  cargoLock = {
-    lockFile = ./Cargo.lock;
-  };
-
-  postPatch = ''
-    ln -s ${./Cargo.lock} Cargo.lock
-  '';
+  cargoHash = "...";
 
   nativeBuildInputs = [
     pkg-config
