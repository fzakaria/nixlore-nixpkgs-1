From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] entangled: init at 2.1.12
Date: Fri, 13 Jun 2025 08:13:12 +0000
Message-ID: <357554.rc2144457540@nixpkgs.nixlore.dev>
In-Reply-To: <357554.rc2086948765@nixpkgs.nixlore.dev>
References: <357554@nixpkgs.nixlore.dev> <357554.rc2086948765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357554#discussion_r2144457540
X-GitHub-Login: mgttlinger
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

My reasoning was that I wanted to say "everything where python runs" as the tool does not have specific requirements f its own
