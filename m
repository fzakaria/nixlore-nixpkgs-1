From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: expose the version on the derivation
Date: Sat, 30 Nov 2024 09:40:07 +0000
Message-ID: <360303.rc1864186665@nixpkgs.nixlore.dev>
In-Reply-To: <360303.rc1864154845@nixpkgs.nixlore.dev>
References: <360303@nixpkgs.nixlore.dev> <360303.rc1864154845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360303#discussion_r1864186665
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/julia-modules/default.nix b/pkgs/development/julia-modules/default.nix
> @@ -167,6 +167,7 @@ runCommand "julia-${julia.version}-env" {
>  
>    inherit julia;
>    inherit juliaWrapped;
> +  version = julia.version;
>    meta = julia.meta;

Thanks! Done, and I also realized everything in here might as well go in `passthru`.
