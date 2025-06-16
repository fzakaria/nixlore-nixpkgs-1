From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Mon, 16 Jun 2025 00:06:15 +0000
Message-ID: <414318.rc2148870535@nixpkgs.nixlore.dev>
In-Reply-To: <414318.patch.b116a64056a1@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev> <414318.patch.b116a64056a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#discussion_r2148870535
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +
> +        - A desktop entry is included for integration with graphical environments.
> +
> +      Building from source is possible, but upstream disables signing in source builds. Using the
> +      official binary avoids this limitation and provides full functionality.
> +    '';
> +    maintainers = with lib.maintainers; [ vaavaav ];
> +    platforms = lib.platforms.unix;

The derivation itself is linux only for now due to `proot`

https://github.com/NixOS/nixpkgs/blob/41ace8639329b3f18e0a6e595e42bb74f1297db4/pkgs/by-name/pr/proot/package.nix#L62
