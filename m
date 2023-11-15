From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/manual: init chapter on fhs binaries
Date: Wed, 15 Nov 2023 07:42:48 +0000
Message-ID: <264433.rc1393776032@nixpkgs.nixlore.dev>
In-Reply-To: <264433.rc1376752212@nixpkgs.nixlore.dev>
References: <264433@nixpkgs.nixlore.dev> <264433.rc1376752212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264433#discussion_r1393776032
X-GitHub-Login: fricklerhandwerk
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

It's not wrong to have an extensive example with detailed explanations. It would help to motivate a bit though, because at first glance - in context of Nixpkgs - it's not clear why you'd do imperative package management to begin with and won't use Nixpkgs facilities.
