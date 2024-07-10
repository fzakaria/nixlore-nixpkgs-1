From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 10 Jul 2024 08:39:58 +0000
Message-ID: <322573.rc1671869454@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1671867522@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1671867522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1671869454
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    # non-linux platforms may experience errors
> +    # on certain subcommands due to this issue.
> +    lib.optional stdenv.isLinux autoPatchelfHook;
> +
> +  pnpmDeps = pnpm_9.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-aTTaiGXm1WYwmy+ljUC9yO3qtvN20SA+24T83dWYrI0=";
> +  };

on it
