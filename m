From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-deepseek: init at 0.1.3
Date: Tue, 06 May 2025 02:08:41 +0000
Message-ID: <403132.rc2074618177@nixpkgs.nixlore.dev>
In-Reply-To: <403132.patch.66b010bdb9e1@nixpkgs.nixlore.dev>
References: <403132@nixpkgs.nixlore.dev> <403132.patch.66b010bdb9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403132#discussion_r2074618177
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-deepseek/default.nix b/pkgs/development/python-modules/langchain-deepseek/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    hash = "sha256-nkL8QO1H29sA6g61Hgt7QrRAfwD3t+0m5JEHyPx8B7Y=";
> +  };
> +
> +  sourceRoot = "${src.name}/libs/partners/deepseek";
> +
> +  build-system = [
> +    pdm-backend
> +    poetry-core

```suggestion
```
I don't think it needs `poetry-core`.
