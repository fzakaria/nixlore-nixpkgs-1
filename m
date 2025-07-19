From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optolith: init at 1.5.2
Date: Sat, 19 Jul 2025 15:23:53 +0000
Message-ID: <423788.rc2217347246@nixpkgs.nixlore.dev>
In-Reply-To: <423788.rc2217345262@nixpkgs.nixlore.dev>
References: <423788@nixpkgs.nixlore.dev> <423788.rc2217345262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423788#discussion_r2217347246
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optolith/package.nix b/pkgs/by-name/op/optolith/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    pango.out
> +    xorg.libX11.out
> +    xorg.libXcomposite.out
> +    xorg.libXdamage.out
> +    xorg.libXext.out
> +    xorg.libXfixes.out
> +    xorg.libXrandr.out
> +    xorg.libxcb.out

I copied this list from nix-alien. I had the same thought, but removing the `.out` pulled in a bunch more unneeded `.dev` outputs, so I thought why not. No strong opinion though, I can remove them :shrug:
