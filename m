From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-chilanka: init at 1.7
Date: Thu, 16 Nov 2023 17:30:22 +0000
Message-ID: <264555.rc1396095853@nixpkgs.nixlore.dev>
In-Reply-To: <264555.rc1395814358@nixpkgs.nixlore.dev>
References: <264555@nixpkgs.nixlore.dev> <264555.rc1395814358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264555#discussion_r1396095853
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/smc-chilanka/default.nix b/pkgs/data/fonts/smc-chilanka/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make otf ${lib.optionalString truetype "ttf"}
> +
> +    runHook postBuild
> +  '';

Updated
