From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pint: init at 0.51.0
Date: Sat, 09 Dec 2023 10:05:12 +0000
Message-ID: <272939.rc1421390813@nixpkgs.nixlore.dev>
In-Reply-To: <272939.rc1421025288@nixpkgs.nixlore.dev>
References: <272939@nixpkgs.nixlore.dev> <272939.rc1421025288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272939#discussion_r1421390813
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "cloudflare";
> +    repo = "pint";
> +    rev = "v${version}";
> +    hash = "sha256-d3KZPPeQJBqdrr81YLusYHc5jLChC1Rf5SYeP/QMeo8=";
> +  };
> +

Good catch, I prefer not to modify the go file for git but wrap the program in the postInstall hook.
