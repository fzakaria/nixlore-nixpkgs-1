From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml-sort: init at 0.23.1
Date: Fri, 14 Jun 2024 11:44:14 +0000
Message-ID: <319793.rc1639701307@nixpkgs.nixlore.dev>
In-Reply-To: <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
References: <319793@nixpkgs.nixlore.dev> <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319793#discussion_r1639701307
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml-sort/package.nix b/pkgs/by-name/to/toml-sort/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-7V2WBZYAdsA4Tiy9/2UPOcThSNE3ZXM713j57KDCegk=";
> +  };
> +
> +  nativeBuildInputs = [ python3Packages.poetry-core ];
> +
> +  propagatedBuildInputs = [ python3Packages.tomlkit ];
> +

There are [tests](https://github.com/pappasam/toml-sort/tree/v0.23.1/tests) to this package. Please use `pytestCheckHook` or write test commands in `checkPhase`.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pytestcheckhook-using-pytestcheckhook
