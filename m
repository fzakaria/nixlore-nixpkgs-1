From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sat, 13 Apr 2024 10:51:18 +0000
Message-ID: <296461.rc1563948408@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1562282511@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1562282511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1563948408
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    owner = "mamba-org";
> +    repo = "mamba";
> +    rev = "${pname}-${version}";
> +    hash = "sha256-HfmvLi9IBWlaGAn2Ej4Bnm4b3l19jEXwNl5IUkdVxi0=";
> +  };
> +  nativeBuildInputs = [
> +    cmake
> +    python3Packages.python

I suggest we merge this as is. If you want this changed to `python3` I suggest we open a separate PR and discuss it there
