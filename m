From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] pocl: remove updateScript
Date: Tue, 22 Apr 2025 01:04:06 +0000
Message-ID: <400707.patch.cd6a5a15fc23@nixpkgs.nixlore.dev>
In-Reply-To: <400707@nixpkgs.nixlore.dev>
References: <400707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400707/commits/cd6a5a15fc232b6273f5413880bfa52f98ae21e2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index e883e1d64136..4075762f19e5 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nix-update-script,
   cmake,
   pkg-config,
   hwloc,
@@ -99,8 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
       lttng-ust
     ];
 
-  passthru.updateScript = nix-update-script { };
-
   nativeInstallCheckInputs = [
     writableTmpDirAsHomeHook
   ];
