From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Fri, 17 Oct 2025 18:31:43 +0000
Message-ID: <404233.rc2440857610@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2431001056@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2431001056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2440857610
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +114,139 @@ rec {
> [...]
> +
> +  gnuOptionFormat =
> +    optionName:
> +    let
> +      shortFormat = {
> +        option = "-${optionName}";
> +        sep = "";
> +        skipBool = true;

I've just added `toCommandLineGNU` and `toCommandLineShellGNU` (and while I was at it, I removed `gnuOptionFormat` and `gnuOptionFormatLong`), so I'll consider this resolved.
