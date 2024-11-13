From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghstack: init at 0.9.4
Date: Wed, 13 Nov 2024 23:11:43 +0000
Message-ID: <354100.rc1841306258@nixpkgs.nixlore.dev>
In-Reply-To: <354100.patch.3287f92b0c7a@nixpkgs.nixlore.dev>
References: <354100@nixpkgs.nixlore.dev> <354100.patch.3287f92b0c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354100#discussion_r1841306258
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghstack/package.nix b/pkgs/by-name/gh/ghstack/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    aiohttp
> +    click
> +    flake8
> +    requests
> +    typing-extensions
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  ];
  
  pythonImportsCheck = [ "ghstack" ];

  passthru.updateScript = nix-update-script { };
```
