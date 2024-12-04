From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Wed, 04 Dec 2024 20:38:05 +0000
Message-ID: <361563.rc1870249127@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870196006@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870196006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1870249127
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
> @@ -220,6 +220,29 @@ netcore_target_packages () {
> [...]
> +        pkgs+=(
> +            "Microsoft.WindowsDesktop.App.Runtime.$rid"
> +        )
> +    fi
> +
> +    generate_package_list "$version" '      ' "${pkgs[@]}"
> +}
> +

I don't know if this is a use case we want to support given that nixpkgs doesn't have support in general for building windows packages...
