From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Wed, 04 Dec 2024 19:51:57 +0000
Message-ID: <361563.rc1870196006@nixpkgs.nixlore.dev>
In-Reply-To: <361563.patch.786747c21ea1@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.patch.786747c21ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1870196006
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

Do we have plans to support building windows apps in nixpkgs now? I've been out of the loop so I didn't know about this initiative
