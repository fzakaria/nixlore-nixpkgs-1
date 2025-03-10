From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .editorconfig: unify free-standing bash indent with Nix-embedded bash indent
Date: Mon, 10 Mar 2025 01:47:33 +0000
Message-ID: <388089.rc1986499712@nixpkgs.nixlore.dev>
In-Reply-To: <388089.rc1986072360@nixpkgs.nixlore.dev>
References: <388089@nixpkgs.nixlore.dev> <388089.rc1986072360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388089#discussion_r1986499712
X-GitHub-Login: philiptaron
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

Any change is going to be annoying. Frankly, the current situation is annoying. Are you proposing that no change to this file is possible on annoyance grounds, since this argument applies to _any_ sort of change?

My supposition is that the annoyance is going to be minor in the grand scope of things, and that having shell code written from Nix and shell code written in a free-standing file look the same is Good, Actually.
