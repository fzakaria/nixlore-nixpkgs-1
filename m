From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm_sensors: 3.6.0 -> 3.6.2
Date: Wed, 11 Jun 2025 21:14:07 +0000
Message-ID: <415786.rc2141130783@nixpkgs.nixlore.dev>
In-Reply-To: <415786.patch.06314eec2e9c@nixpkgs.nixlore.dev>
References: <415786@nixpkgs.nixlore.dev> <415786.patch.06314eec2e9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415786#discussion_r2141130783
X-GitHub-Login: oxalica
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

Is it okay to call it "openSUSE fork"? I'm not sure if @hramrach is doing it on behalf of OpenSUSE, or as a personal fork that is used by distros.
