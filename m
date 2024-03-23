From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Sat, 23 Mar 2024 10:49:33 +0000
Message-ID: <298088.rc1536612824@nixpkgs.nixlore.dev>
In-Reply-To: <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev> <298088.patch.4eea91bac0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#discussion_r1536612824
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  typescript,
> +  esbuild,
> +  makeWrapper,
> +  nodejs,
> +}:

```suggestion
{ lib
, buildNpmPackage
, fetchFromGitHub
, typescript
, esbuild
, makeWrapper
, nodejs
}:
```
See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#syntax:

> but if they don't fit on one line they're written as:
> 
> { arg1, arg2, arg3
> , arg4, ...
> , # Some comment...
>   argN
> }:
