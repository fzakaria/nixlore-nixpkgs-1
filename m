From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dxpy: init at 0.379.0
Date: Tue, 04 Jun 2024 16:29:18 +0000
Message-ID: <317131.rc1626304236@nixpkgs.nixlore.dev>
In-Reply-To: <317131.patch.fe7db474291b@nixpkgs.nixlore.dev>
References: <317131@nixpkgs.nixlore.dev> <317131.patch.fe7db474291b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317131#discussion_r1626304236
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dxpy/default.nix b/pkgs/development/python-modules/dxpy/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    certifi
> +    urllib3
> +    python-dateutil
> +    websocket-client
> +    argcomplete
> +    psutil
> +  ];
> +

there are optional dependencies https://github.com/dnanexus/dx-toolkit/blob/8d03d5c420493d5eadd15ba1cd7b9716a8e70fb4/src/python/setup.py#L102

please add `passthru.optional-dependencies`, see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#how-to-add-optional-dependencies-python-optional-dependencies
