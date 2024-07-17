From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prettier-plugin-go-template: add package
Date: Wed, 17 Jul 2024 13:08:37 +0000
Message-ID: <325309.rc1681022654@nixpkgs.nixlore.dev>
In-Reply-To: <325309.patch.aaf4ff508b0e@nixpkgs.nixlore.dev>
References: <325309@nixpkgs.nixlore.dev> <325309.patch.aaf4ff508b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325309#discussion_r1681022654
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier-plugin-go-template/package.nix b/pkgs/by-name/pr/prettier-plugin-go-template/package.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "prettier-plugin-go-template";

```suggestion
  pname = "prettier-plugin-go-template";
  version = "0-unstable-2023-07-26";
```
