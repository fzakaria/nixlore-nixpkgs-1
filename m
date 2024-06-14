From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toml-sort: init at 0.23.1
Date: Fri, 14 Jun 2024 11:33:37 +0000
Message-ID: <319793.rc1639690873@nixpkgs.nixlore.dev>
In-Reply-To: <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
References: <319793@nixpkgs.nixlore.dev> <319793.patch.6a8f3db202b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319793#discussion_r1639690873
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml-sort/package.nix b/pkgs/by-name/to/toml-sort/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pappasam";
> +    repo = "toml-sort";
> +    rev = "v${version}";
> +    hash = "sha256-7V2WBZYAdsA4Tiy9/2UPOcThSNE3ZXM713j57KDCegk=";
> +  };
> +
> +  nativeBuildInputs = [ python3Packages.poetry-core ];

```suggestion
  build-system = [ python3Packages.poetry-core ];
```
Use `build-system` to conform `pyproject.toml`
