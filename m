From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcommits: init at 0.18.0
Date: Tue, 12 Nov 2024 17:38:25 +0000
Message-ID: <352734.rc1838520713@nixpkgs.nixlore.dev>
In-Reply-To: <352734.patch.a253047a4239@nixpkgs.nixlore.dev>
References: <352734@nixpkgs.nixlore.dev> <352734.patch.a253047a4239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352734#discussion_r1838520713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lolcommits/package.nix b/pkgs/by-name/lo/lolcommits/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    name = "${pname}-deps-${version}";
> +    gemdir = ./.;
> +  };
> +
> +  path = lib.makeBinPath [
> +    mplayer
> +    imagemagick
> +  ];

```suggestion
```
