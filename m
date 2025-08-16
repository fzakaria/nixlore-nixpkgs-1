From: "teatwig" <teatwig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfirePlugins.qwf-overview: init at 1.0.0
Date: Sat, 16 Aug 2025 14:14:48 +0000
Message-ID: <400509.rc2280447264@nixpkgs.nixlore.dev>
In-Reply-To: <400509.rc2279918511@nixpkgs.nixlore.dev>
References: <400509@nixpkgs.nixlore.dev> <400509.rc2279918511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400509#discussion_r2280447264
X-GitHub-Login: teatwig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/qwf-overview.nix b/pkgs/applications/window-managers/wayfire/qwf-overview.nix
> @@ -0,0 +1,63 @@
> [...]
> +  libGL,
> +  libinput,
> +  libxkbcommon,
> +  nlohmann_json,
> +  xcbutilwm,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

Done!
Thanks for the suggestion!
