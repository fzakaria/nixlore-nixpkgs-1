From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vkd3d: 1.10 -> 1.12
Date: Tue, 18 Jun 2024 19:38:39 +0000
Message-ID: <294280.rc1644956664@nixpkgs.nixlore.dev>
In-Reply-To: <294280.rc1643549631@nixpkgs.nixlore.dev>
References: <294280@nixpkgs.nixlore.dev> <294280.rc1643549631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294280#discussion_r1644956664
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vk/vkd3d/package.nix b/pkgs/by-name/vk/vkd3d/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  outputs = [ "out" "dev" "lib" ];
> +
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    bison
> +    flex
> +    pkg-config
> +    wine

I think they mean this?

`wine` optionally depends on `vkd3d`.
`vkd3d` always depends on `wine`.

`SDL2` optionally depends on `pipewire`.
`pipewire` optionally depends on `SDL2`.
