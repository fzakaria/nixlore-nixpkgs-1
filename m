From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: init at 3.1.0
Date: Mon, 04 Nov 2024 19:15:20 +0000
Message-ID: <345810.rc1828255396@nixpkgs.nixlore.dev>
In-Reply-To: <345810.rc1826858760@nixpkgs.nixlore.dev>
References: <345810@nixpkgs.nixlore.dev> <345810.rc1826858760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345810#discussion_r1828255396
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowflake-cli/package.nix b/pkgs/by-name/sn/snowflake-cli/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    setuptools
> +    tomlkit
> +    # Typer needs to be >=0.12.5
> +    (typer.overridePythonAttrs (
> +      oldAttrs:
> +      let
> +        # Shadow the version for this override
> +        version = "0.12.5";

Thanks! Rebased my branch
