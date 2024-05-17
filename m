From: "bwkam" <bwkam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] zotify: init at 0.6.13
Date: Fri, 17 May 2024 08:16:53 +0000
Message-ID: <310701.rc1604534682@nixpkgs.nixlore.dev>
In-Reply-To: <310701.rc1604182176@nixpkgs.nixlore.dev>
References: <310701@nixpkgs.nixlore.dev> <310701.rc1604182176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310701#discussion_r1604534682
X-GitHub-Login: bwkam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotify/package.nix b/pkgs/by-name/zo/zotify/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    tabulate
> +    tqdm
> +    librespot
> +    pwinput
> +    protobuf
> +  ];
> +
> +  doCheck = false;

There were no tests, but I guess I shouldn't have explicitly disabled it. I added `pythonImportsCheck` now.
