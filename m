From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] golden-cheetah-bin: 3.6 -> 3.7DEV2410, add darwin
Date: Tue, 10 Dec 2024 05:35:29 +0000
Message-ID: <363290.rc1877349102@nixpkgs.nixlore.dev>
In-Reply-To: <363290.rc1876460981@nixpkgs.nixlore.dev>
References: <363290@nixpkgs.nixlore.dev> <363290.rc1876460981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363290#discussion_r1877349102
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golden-cheetah-bin/darwin.nix b/pkgs/by-name/go/golden-cheetah-bin/darwin.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    undmg
> +  ];
> +  dontBuild = true;
> +  installPhase = ''

done
