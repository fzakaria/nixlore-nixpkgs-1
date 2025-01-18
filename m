From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpick: fix build with boost 1.86.0.
Date: Sat, 18 Jan 2025 16:02:38 +0000
Message-ID: <371989.rc1921097553@nixpkgs.nixlore.dev>
In-Reply-To: <371989.patch.2f194c456a58@nixpkgs.nixlore.dev>
References: <371989@nixpkgs.nixlore.dev> <371989.patch.2f194c456a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371989#discussion_r1921097553
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpick/package.nix b/pkgs/by-name/gp/gpick/package.nix
> @@ -2,11 +2,10 @@
> [...]
>    cmake,
> -  wrapGAppsHook3,
>    boost,
> -  pkg-config,
> -  gtk3,
>    ragel,
> +  pkg-config,
> +  wrapGAppsHook3,

Why move `pkg-config` and `wrapGAppsHook3` around? This could just be deleting `gtk3`.
