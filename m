From: "birkb" <birkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.2 -> 0.15.3
Date: Thu, 16 May 2024 20:09:52 +0000
Message-ID: <312273.c2116093978@nixpkgs.nixlore.dev>
In-Reply-To: <312273@nixpkgs.nixlore.dev>
References: <312273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312273#issuecomment-2116093978
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @birkb
>
> I managed to get nurl working:
>
> ```
> nurl https://github.com/ko-build/ko 2a4c12f410f678ee72c2dcd8036ceb1b9b113c10
> $ nix flake prefetch --extra-experimental-features 'nix-command flakes' --json github:ko-build/ko/2a4c12f410f678ee72c2dcd8036ceb1b9b113c10
> fetchFromGitHub {
>   owner = "ko-build";
>   repo = "ko";
>   rev = "2a4c12f410f678ee72c2dcd8036ceb1b9b113c10";
>   hash = "sha256-H/S2TNzUIAjHDCrfQ3pkHC3yVf1k1DYkR5eBme8Cuq4=";
> }
> ```
>
> The one thing that I noticed is that `rev` isn't `refs/tags/v1.15.3` ... will that be an issue?

`src.rev` contains the commit id of that release. You can crosscheck that on the [release page](https://github.com/ko-build/ko/releases/tag/v0.15.3) checking the link behind the short commit id.
https://github.com/NixOS/nixpkgs/assets/10164833/1dcf58fe-5ce8-43de-9067-85e1275ed62f
