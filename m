From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/cli: add toCommandLine
Date: Thu, 29 May 2025 21:40:37 +0000
Message-ID: <404233.rc2114791859@nixpkgs.nixlore.dev>
In-Reply-To: <404233.rc2114688973@nixpkgs.nixlore.dev>
References: <404233@nixpkgs.nixlore.dev> <404233.rc2114688973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404233#discussion_r2114791859
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/cli.nix b/lib/cli.nix
> @@ -145,4 +146,108 @@ rec {
>  
>      in
>      builtins.concatLists (lib.mapAttrsToList render options);
> +
> +  goOptionFormat = optionName: {

That makes perfect sense, I'll remove it. I agree that Go creating its own syntax wasn't a good idea.
