From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atuin: 16.0.0 -> 17.0.1
Date: Sun, 29 Oct 2023 02:00:32 +0000
Message-ID: <263530.rc1375355083@nixpkgs.nixlore.dev>
In-Reply-To: <263530.patch.17983c800bc0@nixpkgs.nixlore.dev>
References: <263530@nixpkgs.nixlore.dev> <263530.patch.17983c800bc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263530#discussion_r1375355083
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/atuin/default.nix b/pkgs/tools/misc/atuin/default.nix
> @@ -4,31 +4,32 @@
> [...]
>  
>    # TODO: unify this to one hash because updater do not support this
>    cargoHash =
>      if stdenv.isLinux
> -    then "sha256-Ami88ScGj58jCCat4MMDvjZtV5WglmrlggpQfo+LPjs="
> -    else "sha256-HQMZ9w1C6go16XGrPNniQZliIQ/5yAp2w/uUwAOQTM0=";
> +    then "sha256-AhoXmEjXsi/OgFX3htOA6A/lWegUFlsywdotX3PDwcs="
> +    else lib.fakeHash;

I got `sha256-/nCnZ64pM8oWVX9a4JCeCZRyuo7aVc8YaBVEMbiRsqE=` on aarch64-darwin
