From: "snaakey" <snaakey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] vapoursynth-{bm3d,bm3dcuda,bm3dcpu,bm3dhip,dfttest,hqdn3d,knlmeanscl,wnnm},vs-{dfttest2,dfttest2cuda,dfttest2gcc,dfttest2hip,nlm-cuda,nlm-ispc},neo_{dfttest,f3kdb}: init
Date: Fri, 09 Aug 2024 15:22:24 +0000
Message-ID: <333321.rc1711668224@nixpkgs.nixlore.dev>
In-Reply-To: <333321.rc1711381534@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev> <333321.rc1711381534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321#discussion_r1711668224
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vapoursynth-wnnm/package.nix b/pkgs/by-name/va/vapoursynth-wnnm/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    })
> +    (fetchFromGitHub {
> +      owner = "vectorclass";
> +      repo = "version2";
> +      rev = "refs/tags/v2.02.01";
> +      name = "vectorclass";
> +      hash = "sha256-45qt0vGz6ibEmcoPZDOeroSivoVnFkvMEihjXJXa8lU=";
> +    })

Currently the only packages that use this repo are some of the vapoursynth plugins I packaged. Not sure how useful that would be for other people. If I encounter more packages using `vectorclass` I will package it separately.
