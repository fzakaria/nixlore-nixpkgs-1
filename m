From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnsprcy : 0.2.0 -> 0.3.2
Date: Tue, 01 Apr 2025 08:31:03 +0000
Message-ID: <395109.rc2022401084@nixpkgs.nixlore.dev>
In-Reply-To: <395109.rc2022394964@nixpkgs.nixlore.dev>
References: <395109@nixpkgs.nixlore.dev> <395109.rc2022394964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2022401084
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cn/cnsprcy/package.nix b/pkgs/by-name/cn/cnsprcy/package.nix
> @@ -1,33 +1,51 @@
> [...]
> +  lib, # Dependencies/arguments
>    fetchFromSourcehut,
>    rustPlatform,
>    sqlite,
>  }:
>  
> -rustPlatform.buildRustPackage {
> +rustPlatform.buildRustPackage rec {

Thanks for reminding me, we want to re-use the version in `src.tag` (see [here](https://github.com/NixOS/nixpkgs/pull/395109#discussion_r2022399358))
