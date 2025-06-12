From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm_sensors: 3.6.0 -> 3.6.2
Date: Thu, 12 Jun 2025 06:14:57 +0000
Message-ID: <415786.rc2141797653@nixpkgs.nixlore.dev>
In-Reply-To: <415786.rc2141130783@nixpkgs.nixlore.dev>
References: <415786@nixpkgs.nixlore.dev> <415786.rc2141130783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415786#discussion_r2141797653
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
> @@ -80,28 +63,24 @@ stdenv.mkDerivation {
> [...]
> +  '';
>  
>    meta = {
>      homepage = "https://hwmon.wiki.kernel.org/lm_sensors";
> -    changelog = "https://raw.githubusercontent.com/lm-sensors/lm-sensors/${tag}/CHANGES";
> -    description = "Tools for reading hardware sensors";
> +    changelog = "https://raw.githubusercontent.com/hramrach/lm-sensors/${tag}/CHANGES";
> +    description = "Tools for reading hardware sensors - openSUSE fork";

My understanding is that it is in his capacity as a suse employee, but we can of course also just drop that bit here. We don't really gain anything by leaving it in here.
