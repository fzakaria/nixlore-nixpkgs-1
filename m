From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dosbox-staging: 0.80.1 -> 0.81.1
Date: Mon, 13 May 2024 21:52:28 +0000
Message-ID: <310664.rc1599129602@nixpkgs.nixlore.dev>
In-Reply-To: <310664.rc1597792319@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev> <310664.rc1597792319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664#discussion_r1599129602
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

Do you want to add yourself to `meta.maintainers`?
