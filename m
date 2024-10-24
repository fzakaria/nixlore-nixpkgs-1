From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmenu-extended: init at 1.2.1
Date: Thu, 24 Oct 2024 06:59:45 +0000
Message-ID: <301107.rc1814383028@nixpkgs.nixlore.dev>
In-Reply-To: <301107.patch.30c1750c6f6a@nixpkgs.nixlore.dev>
References: <301107@nixpkgs.nixlore.dev> <301107.patch.30c1750c6f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301107#discussion_r1814383028
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmenu-extended/package.nix b/pkgs/by-name/dm/dmenu-extended/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    python3Packages.setuptools
> +    dmenu
> +  ];
> +
> +  meta = with lib; {
> +    description = "An extension to dmenu for quickly opening files and folders";
> +    homepage = "https://github.com/MarkHedleyJones/dmenu-extended";
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
