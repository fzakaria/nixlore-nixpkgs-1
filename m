From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_vkquake:_1.22.3_=E2=86=92_1.31.0?=
Date: Wed, 31 Jul 2024 12:00:34 +0000
Message-ID: <329327.rc1698389907@nixpkgs.nixlore.dev>
In-Reply-To: <329327.patch.10b32454ad5f@nixpkgs.nixlore.dev>
References: <329327@nixpkgs.nixlore.dev> <329327.patch.10b32454ad5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329327#discussion_r1698389907
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
> @@ -1,30 +1,52 @@
> [...]
> -
>    nativeBuildInputs = [
>      makeWrapper
> +    glslang
> +    meson
> +    ninja
> +    pkg-config
>      vulkan-headers

Aren't glslang/vulkan-headers supposed to go in buildInputs?
