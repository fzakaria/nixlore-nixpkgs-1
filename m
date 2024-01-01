From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gprename: init at 20230429
Date: Mon, 01 Jan 2024 12:11:37 +0000
Message-ID: <277935.rc1439016602@nixpkgs.nixlore.dev>
In-Reply-To: <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
References: <277935@nixpkgs.nixlore.dev> <277935.patch.934dd380bf23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277935#discussion_r1439016602
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gprename/package.nix b/pkgs/by-name/gp/gprename/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    moreutils
> +  ];
> +
> +  postPatch = ''
> +    # dont do desktop-file-install and update-desktop-database
> +    grep -Ev 'desktop-file-install|update-desktop-database' Makefile | sponge Makefile
> +
> +    # fix paths

```suggestion
```

This is not as if no one understands what substituteInPlace does...
