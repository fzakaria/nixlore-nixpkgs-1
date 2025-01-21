From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Tue, 21 Jan 2025 10:04:29 +0000
Message-ID: <359496.rc1923420681@nixpkgs.nixlore.dev>
In-Reply-To: <359496.rc1922817757@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.rc1922817757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1923420681
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notonoto-hs/package.nix b/pkgs/by-name/no/notonoto-hs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "notonoto-hs";
> +  version = "0.0.3";
> +
> +  src = fetchzip {
> +    url = "https://github.com/yuru7/NOTONOTO/releases/download/v${version}/NOTONOTO_HS_v${version}.zip";
> +    hash = "sha256-TUlrASn7Lfyb9UoUk0ssV2j+ereqzRQAsnHCMkTL+04=";
> +  };
> +

I am trying to build it from source but when using `ttautohint-py` it requires a C dll that comes with it but is still not detected when building the package, it is recognized when building the fonts locally.
