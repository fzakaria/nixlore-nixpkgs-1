From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: init at 3.1.0
Date: Sat, 02 Nov 2024 21:48:33 +0000
Message-ID: <345810.rc1826858760@nixpkgs.nixlore.dev>
In-Reply-To: <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
References: <345810@nixpkgs.nixlore.dev> <345810.patch.483eb12ac9a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345810#discussion_r1826858760
X-GitHub-Login: FliegendeWurst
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

This is the default version in nixpkgs
