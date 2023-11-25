From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Sat, 25 Nov 2023 08:40:07 +0000
Message-ID: <264433.rc1404804426@nixpkgs.nixlore.dev>
In-Reply-To: <264433.rc1376752212@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.rc1376752212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1404804426
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/fhs.chapter.md b/nixos/doc/manual/configuration/fhs.chapter.md
> @@ -0,0 +1,199 @@
> [...]
> +
> +```bash
> +$ nix-shell shell.nix
> +$ micromamba env create -n omnimotion python=3.8
> +$ eval "$(micromamba shell hook --shell=bash)"
> +$ micromamba activate omnimotion
> +$ micromamba install ...
> +$ pip install ...

I think the people that want to use these types of applications and landed here, know why they want to use them. No need to do marketing here.
