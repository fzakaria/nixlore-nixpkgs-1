From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python311Packages.pydantic: 1.10.12 -> 2.3.0
Date: Mon, 08 Jan 2024 05:25:53 +0000
Message-ID: <269633.rc1444181860@nixpkgs.nixlore.dev>
In-Reply-To: <269633.rc1444176311@nixpkgs.nixlore.dev>
References: <269633@nixpkgs.nixlore.dev> <269633.rc1444176311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269633#discussion_r1444181860
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -1,127 +1,77 @@
> [...]
> +    hatchling
>    ];
>  
>    propagatedBuildInputs = [
> -    devtools
> -    pyupgrade
> +    annotated-types
> +    pydantic-core

When making comments such as this, can you bring forward your research and not make us do our own?
