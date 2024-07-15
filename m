From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Mon, 15 Jul 2024 00:31:53 +0000
Message-ID: <320189.rc1677238052@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1672010238@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1672010238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1677238052
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [ pytest ];
> +
> +  meta = {
> +    changelog =
> +      "https://gitlab.com/dmt-development/dmt-core/-/blob/Version_${version}/CHANGELOG?ref_type=tags";
> +    description =
> +      "Python tool to help modeling engineers extract model parameters, run circuit and TCAD simulations and automate infrastructure.";

I wonder if `nixfmt` installs `nixfmt-classic`. I see there's a specific `nixfmt-rfc-style` which I'll have to make use of.
