From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireplace: init at 0-unstable-2020-02-02
Date: Sun, 08 Sep 2024 00:33:12 +0000
Message-ID: <340389.rc1749016514@nixpkgs.nixlore.dev>
In-Reply-To: <340389.patch.6bf23634b286@nixpkgs.nixlore.dev>
References: <340389@nixpkgs.nixlore.dev> <340389.patch.6bf23634b286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340389#discussion_r1749016514
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireplace/package.nix b/pkgs/by-name/fi/fireplace/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    hash = "sha256-2NUE/zaFoGwkZxgvVCYXxToiL23aVUFwFNlQzEq9GEc=";
> +  };
> +
> +  meta = {
> +    description = "A cozy fireplace in your terminal";
> +    homepage = "https://github.com/Wyatt915/fireplace";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ multivac61 ];

Please add yourself to the maintainers list, otherwise this is a failing evaluation.
