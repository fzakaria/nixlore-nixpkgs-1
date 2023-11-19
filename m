From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Various python dependencies for stable-diffusion-webui
Date: Sun, 19 Nov 2023 14:31:02 +0000
Message-ID: <268015.rc1398411903@nixpkgs.nixlore.dev>
In-Reply-To: <268015.rc1396680426@nixpkgs.nixlore.dev>
References: <268015@nixpkgs.nixlore.dev> <268015.rc1396680426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268015#discussion_r1398411903
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/basicsr/default.nix b/pkgs/development/python-modules/basicsr/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "XPixelGroup";
> +    repo = "BasicSR";
> +    rev = "v${version}";
> +    hash = "sha256-UfwwwF0h0c5oPeGhj0w5Zw2edjPNoQWNG4pKHBwMU2I=";
> +  };

Where do these extra files originate from? Really a fan of unvendoring this garbage as much as possible.
