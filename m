From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmixer: init at 0.5.5
Date: Sun, 09 Mar 2025 09:46:26 +0000
Message-ID: <388391.rc1986268552@nixpkgs.nixlore.dev>
In-Reply-To: <388391.patch.f4d30027df04@nixpkgs.nixlore.dev>
References: <388391@nixpkgs.nixlore.dev> <388391.patch.f4d30027df04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388391#discussion_r1986268552
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsmixer/package.nix b/pkgs/by-name/rs/rsmixer/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  makeBinaryWrapper,
> +  libpulseaudio,
> +}:
> +let
> +  pname = "rsmixer";

It builds successfully but I couldn't really use it for anything other than listing audio sources. Trying to change volume or the default output is ignored. The program also hangs when I try to exit with `q`.
