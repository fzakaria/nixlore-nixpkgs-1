From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] issurge: init at 1.2.0
Date: Fri, 23 May 2025 20:23:24 +0000
Message-ID: <410164.rc2105368171@nixpkgs.nixlore.dev>
In-Reply-To: <410164.rc2105338084@nixpkgs.nixlore.dev>
References: <410164@nixpkgs.nixlore.dev> <410164.rc2105338084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410164#discussion_r2105368171
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/issurge/package.nix b/pkgs/by-name/is/issurge/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  dependencies = with python3.pkgs; [
> +    docopt
> +    rich
> +  ];
> +
> +  buildInputs = with pkgs; [

No it didn't: https://github.com/NixOS/nixpkgs/blob/55d1f923c480dadce40f5231feb472e81b0bab48/pkgs/by-name/ni/nix-init/package.nix

You might've referred to a flake, which is a different thing with a different scope. Here packages are called with `callPackage`, hence differences
