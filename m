From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .editorconfig: unify free-standing bash indent with Nix-embedded bash indent
Date: Mon, 10 Mar 2025 11:01:20 +0000
Message-ID: <388089.rc1987063275@nixpkgs.nixlore.dev>
In-Reply-To: <388089.rc1986072360@nixpkgs.nixlore.dev>
References: <388089@nixpkgs.nixlore.dev> <388089.rc1986072360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388089#discussion_r1987063275
X-GitHub-Login: Mic92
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

There is [shfmt](https://github.com/patrickvane/shfmt)
