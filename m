From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 10 Jul 2024 09:08:10 +0000
Message-ID: <322573.rc1671913446@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1671899142@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1671899142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1671913446
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    # non-linux platforms may experience errors
> +    # on certain subcommands due to this issue.
> +    [
> +      llvmPackages.libcxx
> +      llvmPackages.libunwind
> +      musl
> +      xorg.libX11
> +    ];

i already used nixfmt. i believe it's the rfc-style already.
just to be sure, i used the instructions from nixfmt github
`nix-env -f https://github.com/NixOS/nixfmt/archive/master.tar.gz -i`
and installed an entirely different copy. it had the same results.
