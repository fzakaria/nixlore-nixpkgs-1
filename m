From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfbview: init at 0.6.0
Date: Fri, 19 Sep 2025 13:41:05 +0000
Message-ID: <416645.rc2362936507@nixpkgs.nixlore.dev>
In-Reply-To: <416645.patch.7932f8092de5@nixpkgs.nixlore.dev>
References: <416645@nixpkgs.nixlore.dev> <416645.patch.7932f8092de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416645#discussion_r2362936507
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jf/jfbview/package.nix b/pkgs/by-name/jf/jfbview/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    openjpeg
> +    zlib
> +    xorg.libX11
> +  ];
> +
> +  preConfigure = ''
> +    export LDFLAGS='-lImlib2'
> +  '';

```suggestion
  env.LDFLAGS='-lImlib2'
```
