From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.{jax,jaxlib,jaxlib-bin}: 0.4.18 -> 0.4.19
Date: Thu, 19 Oct 2023 21:54:16 +0000
Message-ID: <262149.rc1366178625@nixpkgs.nixlore.dev>
In-Reply-To: <262149.rc1366174928@nixpkgs.nixlore.dev>
References: <262149@nixpkgs.nixlore.dev> <262149.rc1366174928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262149#discussion_r1366178625
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -264,10 +264,10 @@ let
> [...]
>        sha256 = (if cudaSupport then {
> -        x86_64-linux = "sha256-0CfGWlwKsUFP1DHUN6+6wX3cHr5x3TE6NbqYlV5me1E=";
> +        x86_64-linux = "sha256-Z5cSgdRxdKxidaz4b1RlUF4rVcQiUTmQ1OorlBWlpt0=";
>        } else {
> -        x86_64-linux = "sha256-sljmyIligXC7d9fdlpqR32xyMR0UslWs04gXJBD8FTA=";
> -        aarch64-linux = "sha256-eJ4KIkHdcA2EVvyBoNum2cOPcHPFoBOtUTAGufO8FJA=";
> +        x86_64-linux = "sha256-sn7p8FFHWIVdBWnsLsVj5jLiSaTlRm7s/qj2RqvQ3jU=";
> +        aarch64-linux = "";

So that's how people without the exotic architectures are able to version bump exotic hashes. Today I learnt :laughing:
