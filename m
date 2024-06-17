From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vkd3d: 1.10 -> 1.12
Date: Mon, 17 Jun 2024 23:33:05 +0000
Message-ID: <294280.rc1643549631@nixpkgs.nixlore.dev>
In-Reply-To: <294280.patch.7c5ef0c3afa2@nixpkgs.nixlore.dev>
References: <294280@nixpkgs.nixlore.dev> <294280.patch.7c5ef0c3afa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294280#discussion_r1643549631
X-GitHub-Login: SuperSandro2000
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

wine as a nativeBuildInput? I am a bit surprised but with strictDeps it is probably fine.
