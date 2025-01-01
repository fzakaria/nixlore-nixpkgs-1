From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm4flash: init at 0.1.3
Date: Wed, 01 Jan 2025 14:02:50 +0000
Message-ID: <369386.rc1900404627@nixpkgs.nixlore.dev>
In-Reply-To: <369386.rc1899658421@nixpkgs.nixlore.dev>
References: <369386@nixpkgs.nixlore.dev> <369386.rc1899658421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369386#discussion_r1900404627
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm4flash/package.nix b/pkgs/by-name/lm/lm4flash/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "0.1.3";
> +  src = fetchFromGitHub {
> +    owner = "utzig";
> +    repo = "lm4tools";
> +    rev = "v${version}";
> +    hash = "sha256-ZjuCH/XjQEgg6KHAvb95/BkAy+C2OdbtBb/i6K30+uo=";
> +  };
> +  sourceRoot = "${src.name}/lm4flash";

You're more knowledgeable about this than I am, so I guess it's okay like this.
