From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 4.0.5455 -> 4.0.6594
Date: Thu, 12 Dec 2024 08:48:23 +0000
Message-ID: <361077.rc1881626625@nixpkgs.nixlore.dev>
In-Reply-To: <361077.patch.d748cb403ea2@nixpkgs.nixlore.dev>
References: <361077@nixpkgs.nixlore.dev> <361077.patch.d748cb403ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361077#discussion_r1881626625
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-functions-core-tools/package.nix b/pkgs/by-name/az/azure-functions-core-tools/package.nix
> @@ -1,17 +1,19 @@
> [...]
> +{
> +  lib,
>    stdenv,
>    fetchFromGitHub,
>    buildDotnetModule,
>    buildGoModule,
>    dotnetCorePackages,
> +  versionCheckHook,

Unused, but its not worth blocking on this. Unfortunate that upstream doesn't properly update their version
```suggestion
```
