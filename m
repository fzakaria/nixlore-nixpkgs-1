From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] golden-cheetah-bin: 3.6 -> 3.7DEV2410, add darwin
Date: Mon, 09 Dec 2024 18:10:32 +0000
Message-ID: <363290.rc1876460981@nixpkgs.nixlore.dev>
In-Reply-To: <363290.patch.c9448252dd3c@nixpkgs.nixlore.dev>
References: <363290@nixpkgs.nixlore.dev> <363290.patch.c9448252dd3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363290#discussion_r1876460981
X-GitHub-Login: getchoo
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

```suggestion
  ];

  dontBuild = true;

  installPhase = ''
```
Nit
