From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bash-language-server: 5.4.0 -> 5.6.0, make reproducible
Date: Thu, 19 Jun 2025 10:57:56 +0000
Message-ID: <418130.rc2156724838@nixpkgs.nixlore.dev>
In-Reply-To: <418130.patch.32a1066961d1@nixpkgs.nixlore.dev>
References: <418130@nixpkgs.nixlore.dev> <418130.patch.32a1066961d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418130#discussion_r2156724838
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bash-language-server/package.nix b/pkgs/by-name/ba/bash-language-server/package.nix
> @@ -11,29 +11,29 @@
> [...]
> -    hash = "sha256-W25xehcxncBs9QgQBt17F5YHK0b+GDEmt27XzTkyYWg=";
> +    hash = "sha256-NvyqPv5OKgZi3hW98Da8LhsYatmrzrPX8kLOfLr+BrI=";
>    };
>  
>    nativeBuildInputs = [
>      nodejs
> -    pnpm_8.configHook
> +    pnpm_10.configHook

Was the transition to `pnpm_10` and not `pnpm_9`, like what upstream currently uses in `pnpm-lock.yaml` essential for this fix? I'm down to switching to it, Its just that if the transition to `pnpm_10` is not essential, I'd like the commit messages to reflect that clearly.
