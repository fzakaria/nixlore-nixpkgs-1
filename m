From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .editorconfig: unify free-standing bash indent with Nix-embedded bash indent
Date: Mon, 10 Mar 2025 10:07:32 +0000
Message-ID: <388089.rc1986979341@nixpkgs.nixlore.dev>
In-Reply-To: <388089.rc1986072360@nixpkgs.nixlore.dev>
References: <388089@nixpkgs.nixlore.dev> <388089.rc1986072360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388089#discussion_r1986979341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -35,8 +35,12 @@ indent_size = 1
>  [*.{json,lock,md,nix,rb}]
>  indent_size = 2
>  
> -# Match perl/python/shell scripts, set indent width of four
> -[*.{bash,pl,pm,py,sh}]
> +# Match all the Bash code in Nix files, set indent width of two
> +[*.{bash,sh}]

How do I format a file like ``pkgs/stdenv/generic/source-stdenv.sh`` from the cli?
I can probably do it from vim somehow (would need to look it up) or VSCode but is there a tool like nixfmt?
