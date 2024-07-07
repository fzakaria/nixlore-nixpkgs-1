From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] espeak-ng: Pick mbrola voices from XDG_DATA_DIRS
Date: Sun, 07 Jul 2024 20:57:39 +0000
Message-ID: <325124.rc1667763875@nixpkgs.nixlore.dev>
In-Reply-To: <325124@nixpkgs.nixlore.dev>
References: <325124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325124#discussion_r1667763875
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mbrola.nix b/nixos/modules/programs/mbrola.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +let
> +  cfg = config.programs.mbrola;
> +in
> +{
> +  options.programs.mbrola = {
> +    enable = lib.mkEnableOption "linking mbrola speech synthesizer voices installed through [](#opt-environment.systemPackages)";

I am not very happy with this option.
