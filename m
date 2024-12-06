From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add fish completions
Date: Fri, 06 Dec 2024 02:03:04 +0000
Message-ID: <362279.rc1872465210@nixpkgs.nixlore.dev>
In-Reply-To: <362279.patch.7ad1c658a705@nixpkgs.nixlore.dev>
References: <362279@nixpkgs.nixlore.dev> <362279.patch.7ad1c658a705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362279#discussion_r1872465210
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -220,6 +220,8 @@ let
>  
>          install -Dm644 etc/completion.bash $out/share/bash-completion/completions/crystal
>          install -Dm644 etc/completion.zsh $out/share/zsh/site-functions/_crystal
> +        # fish completion was introduced since 1.6.0
> +        test -f etc/completion.fish && install -Dm644 etc/completion.fish $out/share/fish/vendor_completions.d/crystal.fish
>  
>          install -Dm644 man/crystal.1 $out/share/man/man1/crystal.1

`installManPage`
