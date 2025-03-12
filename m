From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashspace: init at 2.3.29
Date: Wed, 12 Mar 2025 12:15:37 +0000
Message-ID: <382081.rc1991364737@nixpkgs.nixlore.dev>
In-Reply-To: <382081.patch.c26bf39dfb47@nixpkgs.nixlore.dev>
References: <382081@nixpkgs.nixlore.dev> <382081.patch.c26bf39dfb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382081#discussion_r1991364737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashspace/package.nix b/pkgs/by-name/fl/flashspace/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    url = "https://github.com/wojciech-kulik/FlashSpace/releases/download/v${version}/FlashSpace.app.zip";
> +    hash = "sha256-aBqlxIPPhx5GwNowf172Ko10g8RXnN7nIJaD3Zh4TPg=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/Applications/${appName}
> +    mkdir $out/bin

```suggestion
    mkdir -p $out/Applications/FlashSpace.app $out/bin
```
