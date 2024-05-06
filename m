From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Mon, 06 May 2024 09:57:03 +0000
Message-ID: <307683.rc1590788134@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1590788134
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    perl
> +    xorg.libX11
> +
> +    csh # for some custom scripting in the repo
> +    tk # for wish
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

tracking issue: #292468
