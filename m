From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Mon, 08 Jul 2024 02:10:46 +0000
Message-ID: <322573.rc1667862668@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1667627795@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1667627795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1667862668
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  nodejs,
> +  npmHooks,
> +  writeScriptBin
> +}:
> +let
> +  srcHash = "sha256-/4iIkvSn85fkRggmIha2kRlW0MEwvzy0ZAmIb8+LpZQ=";
> +  pnpmDepsHash = "sha256-aTTaiGXm1WYwmy+ljUC9yO3qtvN20SA+24T83dWYrI0=";
> +in

this is useful for the update script which you said was unneeded. i'll remove. how would you recommend updating?
