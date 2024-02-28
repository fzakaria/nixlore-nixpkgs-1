From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `pkgs.substitute`: Deprecate `replacements`, introduce `substitutions` that can handle spaces
Date: Wed, 28 Feb 2024 23:30:35 +0000
Message-ID: <287364.rc1506796875@nixpkgs.nixlore.dev>
In-Reply-To: <287364.rc1503420728@nixpkgs.nixlore.dev>
References: <287364@nixpkgs.nixlore.dev> <287364.rc1503420728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287364#discussion_r1506796875
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/substitute/substitute.sh b/pkgs/build-support/substitute/substitute.sh
> @@ -8,7 +8,13 @@ if test -n "$dir"; then
>      mkdir -p $out/$dir
>  fi
>  
> -substitute $src $target $replacements
> +substitutionsList=($replacements)

I'll add a TODO in the Nix file at the warning site :)
