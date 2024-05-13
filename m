From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Mon, 13 May 2024 06:37:01 +0000
Message-ID: <310664.rc1597944467@nixpkgs.nixlore.dev>
In-Reply-To: <310664.rc1597792319@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.rc1597792319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1597944467
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -1,144 +1,87 @@
> [...]
> +  libsndfile,
> +  makeWrapper,
> +  meson,
> +  ninja,
> +  opusfile,
> +  pkg-config,
> +  speexdsp,
> +  nix-update-script,

0. I would not say the manual recommends it, it just says it is common.
1. `gitUpdater` is in-house, while nix-update-script is (a wrapper for) an external tool, https://github.com/Mic92/nix-update
2. I am not sure if we should rely on a tool that explicitly say it is "better suited for interactive usage that might require user-intervention".
