From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares-cli: init at 3.1.1
Date: Fri, 17 May 2024 16:23:25 +0000
Message-ID: <312465.rc1605265758@nixpkgs.nixlore.dev>
In-Reply-To: <312465.patch.be9f031dac81@nixpkgs.nixlore.dev>
References: <312465@nixpkgs.nixlore.dev> <312465.patch.be9f031dac81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312465#discussion_r1605265758
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ares-cli/package.nix b/pkgs/by-name/ar/ares-cli/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, mkYarnPackage
> +, fetchFromGitHub
> +}:
> +mkYarnPackage rec {

```suggestion
buildNpmPackage rec {
```
