From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bash-language-server: 5.4.0 -> 5.6.0, make reproducible
Date: Thu, 19 Jun 2025 12:48:56 +0000
Message-ID: <418130.rc2156950957@nixpkgs.nixlore.dev>
In-Reply-To: <418130.rc2156724838@nixpkgs.nixlore.dev>
References: <418130@nixpkgs.nixlore.dev> <418130.rc2156724838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418130#discussion_r2156950957
X-GitHub-Login: gepbird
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

No, I'm pretty sure it would've been similar with `pnpm_9` too. I'm not entirely sure how the `lockfileVersion` in `pnpm-lock.yaml` works, there are packages that specify eg. `packageManager: pnpm@10.0.0` in `package.json`, but still have `lockfileVersion: 9`
