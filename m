From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixiefairy: init at 0.2.5
Date: Sun, 18 May 2025 18:43:12 +0000
Message-ID: <407446.rc2094598451@nixpkgs.nixlore.dev>
In-Reply-To: <407446.rc2093624863@nixpkgs.nixlore.dev>
References: <407446@nixpkgs.nixlore.dev> <407446.rc2093624863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407446#discussion_r2094598451
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixiefairy/package.nix b/pkgs/by-name/pi/pixiefairy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    loguru
> +    pydantic-yaml
> +    shellingham
> +    typer
> +    urllib3
> +    uvicorn
> +  ];
> +  meta = {

Good catch, I completely forgot the tests
