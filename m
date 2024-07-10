From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dmt-core: init at 2.1.0
Date: Wed, 10 Jul 2024 11:51:37 +0000
Message-ID: <320189.rc1672130137@nixpkgs.nixlore.dev>
In-Reply-To: <320189.rc1672118152@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev> <320189.rc1672118152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189#discussion_r1672130137
X-GitHub-Login: eclairevoyant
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

Also, I'm confused that we are calling it a "tool", but it's evidently not a CLI? We're free to modify the description so long as it explains the project well.
