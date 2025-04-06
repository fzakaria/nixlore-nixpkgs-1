From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] better-commits: init at 1.16.1
Date: Sun, 06 Apr 2025 01:24:46 +0000
Message-ID: <396449.rc2030008294@nixpkgs.nixlore.dev>
In-Reply-To: <396449.patch.c68bb83cf7d2@nixpkgs.nixlore.dev>
References: <396449@nixpkgs.nixlore.dev> <396449.patch.c68bb83cf7d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396449#discussion_r2030008294
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-commits/package.nix b/pkgs/by-name/be/better-commits/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nodejs,
> +  nix-update-script,
> +}:
> +buildNpmPackage rec {

But we do here!

```suggestion
}:

buildNpmPackage rec {
```
