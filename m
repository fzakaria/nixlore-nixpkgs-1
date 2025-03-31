From: "confusedalex" <confusedalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orgformat: init at 0-unstable-2024-10-23
Date: Mon, 31 Mar 2025 08:55:32 +0000
Message-ID: <394282.rc2020642973@nixpkgs.nixlore.dev>
In-Reply-To: <394282.rc2020359186@nixpkgs.nixlore.dev>
References: <394282@nixpkgs.nixlore.dev> <394282.rc2020359186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394282#discussion_r2020642973
X-GitHub-Login: confusedalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orgformat/default.nix b/pkgs/development/python-modules/orgformat/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "5346cc1a5fd670981e9b1d0bbd215eb5c79040d4";
> +    hash = "sha256-4MnA+OzmEGN3KzjsZVwBXASiYTg529cfghpuf4owYJ8=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +

I tried figuring it out, but failed to do so. When I clone the repo and test there, the tests will pass, but will fail when building the nix package. There is test doing something with a timezone environment variable. Maybe this messes things up?
