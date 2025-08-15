From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfirePlugins.qwf-overview: init at 1.0.0
Date: Fri, 15 Aug 2025 21:27:41 +0000
Message-ID: <400509.rc2279918511@nixpkgs.nixlore.dev>
In-Reply-To: <400509.patch.220c2938213f@nixpkgs.nixlore.dev>
References: <400509@nixpkgs.nixlore.dev> <400509.patch.220c2938213f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400509#discussion_r2279918511
X-GitHub-Login: Sigmanificient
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

Can you remove `rec` since you have `finalAttrs`
