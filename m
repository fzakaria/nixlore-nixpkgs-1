From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extension-manager: init at 0.6.1
Date: Sat, 15 Mar 2025 14:21:11 +0000
Message-ID: <390131.rc1996872390@nixpkgs.nixlore.dev>
In-Reply-To: <390131.patch.84ef55739ce0@nixpkgs.nixlore.dev>
References: <390131@nixpkgs.nixlore.dev> <390131.patch.84ef55739ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390131#discussion_r1996872390
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extension-manager/package.nix b/pkgs/by-name/ex/extension-manager/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  libsoup_3,
> +  libxml2,
> +  meson,
> +  ninja,
> +  nix-update-script,
> +  pkg-config,
> +  stdenv,
> +  wrapGAppsHook4,

Please, sort inputs by order of apparition, with the exception of `lib` and `stdenv` remaining at the very top.
