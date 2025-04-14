From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] pocl: remove updateScript
Date: Mon, 14 Apr 2025 19:45:24 +0000
Message-ID: <398653.patch.1d2a98cee9a4@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653/commits/1d2a98cee9a4c4d25f26fac8c5c3393fc8ac3a20
X-GitHub-Login: qbisi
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
