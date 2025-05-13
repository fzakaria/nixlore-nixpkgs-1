From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Tue, 13 May 2025 14:18:57 +0000
Message-ID: <357554.rc2086948765@nixpkgs.nixlore.dev>
In-Reply-To: <357554.patch.389800381191@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.patch.389800381191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r2086948765
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brei/package.nix b/pkgs/by-name/br/brei/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    hypothesis
> +    pytest-asyncio
> +  ];
> +
> +  meta = src.meta // {
> +    description = "Minimal workflow system and alternative to Make";
> +    maintainers = with lib.maintainers; [ mgttlinger ];
> +    platforms = python3Packages.python.meta.platforms;

I think you want `platforms.unix`, or if it supports Windows, `platforms.all`.

Looks good otherwise.
