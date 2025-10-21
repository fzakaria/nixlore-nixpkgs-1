From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 07:45:29 +0000
Message-ID: <404233.rc2447079168@nixpkgs.nixlore.dev>
In-Reply-To: <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.patch.1f4c50ab8116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2447079168
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -111,38 +114,219 @@ rec {
> [...]
> +    Similar to `toCommandLineGNU`, with the exception that this returns a string of shell-escaped arguments instead of a list.
> +  */
> +  toCommandLineShellGNU =
> +    options: attrs: lib.escapeShellArgs (lib.cli.toCommandLineGNU options attrs);
>  
> -      mkList ? k: v: lib.concatMap (mkOption k) v,
> +  /**
> +    Convert an attribute set into a list of GNU-style command line options.

```suggestion
    Converts an attribute set into a list of GNU-style command line options.
```
Please use present-tense :) https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#writing-function-documentation
