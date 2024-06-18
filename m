From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vkd3d: 1.10 -> 1.12
Date: Tue, 18 Jun 2024 02:05:44 +0000
Message-ID: <294280.rc1643633211@nixpkgs.nixlore.dev>
In-Reply-To: <294280.rc1643549631@nixpkgs.nixlore.dev>
References: <294280@nixpkgs.nixlore.dev> <294280.rc1643549631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294280#discussion_r1643633211
X-GitHub-Login: AndersonTorres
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

A typical SDL-like situation...
