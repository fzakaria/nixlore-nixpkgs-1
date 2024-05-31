From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hurl: add shell completions
Date: Fri, 31 May 2024 22:32:31 +0000
Message-ID: <316173.rc1622998993@nixpkgs.nixlore.dev>
In-Reply-To: <316173.rc1622995811@nixpkgs.nixlore.dev>
References: <316173@nixpkgs.nixlore.dev> <316173.rc1622995811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316173#discussion_r1622998993
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
> @@ -39,6 +39,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>    postInstall = ''
>      installManPage docs/manual/hurl.1 docs/manual/hurlfmt.1
> +    installShellCompletion --cmd hurl \
> +      --bash completions/hurl.bash \
> +      --zsh completions/_hurl \
> +      --fish completions/hurl.fish
> +
> +    installShellCompletion --cmd hurlfmt \

I dont think so https://github.com/Orange-OpenSource/hurl/tree/master/completions
