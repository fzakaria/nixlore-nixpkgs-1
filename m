From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radiance: init at 5.4
Date: Sun, 28 Jul 2024 20:35:21 +0000
Message-ID: <307683.rc1694320091@nixpkgs.nixlore.dev>
In-Reply-To: <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
References: <307683@nixpkgs.nixlore.dev> <307683.patch.be8664b55598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307683#discussion_r1694320091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  libX11,
> +  tcsh,
> +  tk,
> +}:
> +let
> +  csh = runCommand "csh" { } ''
> +    mkdir -p $out/bin
> +    cp ${tcsh}/bin/tcsh $out/bin/csh

```suggestion
    ln -s ${tcsh}/bin/tcsh $out/bin/csh
```
