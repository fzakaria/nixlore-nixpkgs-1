From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pydmd: 0.4.0post2302 -> 1.0.0
Date: Mon, 18 Mar 2024 16:44:04 +0000
Message-ID: <294056.rc1528907004@nixpkgs.nixlore.dev>
In-Reply-To: <294056.rc1528615464@nixpkgs.nixlore.dev>
References: <294056@nixpkgs.nixlore.dev> <294056.rc1528615464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294056#discussion_r1528907004
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydmd/default.nix b/pkgs/development/python-modules/pydmd/default.nix
> @@ -6,53 +6,59 @@
> [...]
> -  };
> +    src = fetchFromGitHub {
> +      owner = "PyDMD";
> +      repo = "PyDMD";
> +      rev = "refs/tags/v${version}";
> +      hash = "sha256-vprvq3sl/eNtu4cqg0A4XV96dzUt0nOtPmfwEv0h+PI=";
> +    };
> +

Thanks a lot! For some reason I expected `pyproject = true` to fail if there's no appropriate `pyproject.toml`.
