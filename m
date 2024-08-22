From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafill: init at 2.1.0; libzeep, date, mrc: init
Date: Thu, 22 Aug 2024 18:09:54 +0000
Message-ID: <328849.rc1727604236@nixpkgs.nixlore.dev>
In-Reply-To: <328849.rc1726717824@nixpkgs.nixlore.dev>
References: <328849@nixpkgs.nixlore.dev> <328849.rc1726717824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1727604236
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libzeep/package.nix b/pkgs/by-name/li/libzeep/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mhekkel";
> +    repo = "libzeep";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-74mYjz/jXzEU3j1kHSvTvZcIfX9csVJKTKONAZXUMvs=";
> +  };
> +
> +  prePatch = ''

https://github.com/NixOS/nixpkgs/pull/328849#discussion_r1724149382
