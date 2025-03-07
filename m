From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.atopile: init at 0.2.69
Date: Fri, 07 Mar 2025 23:33:06 +0000
Message-ID: <387962.rc1985842520@nixpkgs.nixlore.dev>
In-Reply-To: <387962.patch.573098527b58@nixpkgs.nixlore.dev>
References: <387962@nixpkgs.nixlore.dev> <387962.patch.573098527b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387962#discussion_r1985842520
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart-schema/default.nix b/pkgs/development/python-modules/quart-schema/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  preCheck = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "--no-cov-on-fail" ""
> +  '';
> +
> +  meta = {
> +    description = "Create subcommand-based CLI programs with docopt";
> +    homepage = "https://github.com/abingham/docopt-subcommands";

add changelog
