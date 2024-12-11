From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Wed, 11 Dec 2024 21:18:31 +0000
Message-ID: <364360.rc1881017043@nixpkgs.nixlore.dev>
In-Reply-To: <364360.r2497024714@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.r2497024714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881017043
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hellwal/default.nix b/pkgs/applications/misc/hellwal/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    mkdir -p $out/share/docs/hellwal/themes
> +    cp -r themes/* $out/share/docs/hellwal/themes/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/danihek/hellwal";
> +    description = "Fast, Extensible Color Palette Generator";

See pkgs/README.md for description wording guidelines
```suggestion
    description = "Fast, extensible color palette generator";
```
