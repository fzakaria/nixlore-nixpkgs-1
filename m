From: "bradymadden97" <bradymadden97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freephite: init at 0.1.6
Date: Thu, 16 Nov 2023 17:23:26 +0000
Message-ID: <267928.rc1396085656@nixpkgs.nixlore.dev>
In-Reply-To: <267928.patch.df3247bf1728@nixpkgs.nixlore.dev>
References: <267928@nixpkgs.nixlore.dev> <267928.patch.df3247bf1728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267928#discussion_r1396085656
X-GitHub-Login: bradymadden97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/freephite/default.nix b/pkgs/development/tools/freephite/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  extraBuildInputs = [
> +    bun
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    echo HERE I AM ONCE AGAIN IM FALLING TO PIECES

Nice
