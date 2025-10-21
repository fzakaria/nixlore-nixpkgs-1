From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Tue, 21 Oct 2025 08:05:37 +0000
Message-ID: <404233.rc2447145546@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2447136421@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2447136421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2447145546
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -38,7 +38,10 @@ rec {
>  
>      :::
>    */
> -  toGNUCommandLineShell = options: attrs: lib.escapeShellArgs (toGNUCommandLine options attrs);
> +  toGNUCommandLineShell =
> +    lib.warn

I am a fan; had some similar thoughts when reviewing.
