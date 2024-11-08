From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmenu-extended: init at 1.2.1
Date: Fri, 08 Nov 2024 12:17:51 +0000
Message-ID: <301107.rc1834310025@nixpkgs.nixlore.dev>
In-Reply-To: <301107.patch.30c1750c6f6a@nixpkgs.nixlore.dev>
References: <301107@nixpkgs.nixlore.dev> <301107.patch.30c1750c6f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301107#discussion_r1834310025
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-extended/package.nix b/pkgs/by-name/dm/dmenu-extended/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    wheel
> +  ];
> +
> +  dependencies = [
> +    python3Packages.setuptools
> +    dmenu
> +  ];
> +

```suggestion
  doCheck = false; # tests modify system
```
