From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emulationstation: refactor
Date: Thu, 25 Jul 2024 10:48:00 +0000
Message-ID: <324444.rc1691243296@nixpkgs.nixlore.dev>
In-Reply-To: <324444.rc1675861035@nixpkgs.nixlore.dev>
References: <324444@nixpkgs.nixlore.dev> <324444.rc1675861035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324444#discussion_r1691243296
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emulationstation/package.nix b/pkgs/by-name/em/emulationstation/package.nix
> @@ -1,31 +1,32 @@
> [...]
> +  libGL,
> +  libGLU,
> +  libvlc,
> +  pkg-config,
> +  rapidjson,
> +  stdenv,
> +  # Configurable options
> +  sources ? callPackage ./sources.nix { },

No, it was on purpose.
