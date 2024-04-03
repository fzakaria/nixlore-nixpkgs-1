From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aircrack-ng: refactor
Date: Wed, 03 Apr 2024 11:57:50 +0000
Message-ID: <301105.rc1549588276@nixpkgs.nixlore.dev>
In-Reply-To: <301105.patch.ad7afa95c63b@nixpkgs.nixlore.dev>
References: <301105@nixpkgs.nixlore.dev> <301105.patch.ad7afa95c63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301105#discussion_r1549588276
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/aircrack-ng/default.nix b/pkgs/tools/networking/aircrack-ng/default.nix
> @@ -1,34 +1,106 @@
> [...]
> +, screen
> +
> +  # Cygwin
> +, libiconv
> +
> +  # options
> +, experimental ? true
> +, gcrypt ? false

It would be nicer to have the options in camelCase, like `enableExperimental`, to distinguish and avoid conflicts with attribute names in kebab-case.
