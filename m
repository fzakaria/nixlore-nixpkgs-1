From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcs: 5.28.1 -> 5.35.0
Date: Sun, 25 May 2025 01:50:31 +0000
Message-ID: <410675.rc2106060915@nixpkgs.nixlore.dev>
In-Reply-To: <410675.patch.15f927506ce5@nixpkgs.nixlore.dev>
References: <410675@nixpkgs.nixlore.dev> <410675.patch.15f927506ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410675#discussion_r2106060915
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
> @@ -21,55 +21,22 @@

Please remove the now-unused dependencies from the top as well.
```patch
diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 6ae38ffd580d..c1773ae709fd 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -2,10 +2,7 @@
   lib,
   stdenv,
   buildGoModule,
-  buildNpmPackage,
   fetchFromGitHub,
-  cacert,
-  unzip,
   pkg-config,
   libGL,
   libX11,
```
