From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixi-pack: init at 0.3.1
Date: Tue, 31 Dec 2024 10:05:38 +0000
Message-ID: <369397.rc1900028186@nixpkgs.nixlore.dev>
In-Reply-To: <369397.rc1900024851@nixpkgs.nixlore.dev>
References: <369397@nixpkgs.nixlore.dev> <369397.rc1900024851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369397#discussion_r1900028186
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixi-pack/package.nix b/pkgs/by-name/pi/pixi-pack/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  stdenv,
> +  rustPlatform,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  pkg-config,
> +  openssl,
> +  nix-update-script,
> +  pixi-pack,

> I change it to order of apparition now, except `lib` in first order although `lib` is used in end.

Yes, this is perfectly right :)
Leave it at the very top.
