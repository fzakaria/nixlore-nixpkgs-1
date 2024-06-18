From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vkd3d: 1.10 -> 1.12
Date: Tue, 18 Jun 2024 08:53:50 +0000
Message-ID: <294280.rc1644095214@nixpkgs.nixlore.dev>
In-Reply-To: <294280.rc1643549631@nixpkgs.nixlore.dev>
References: <294280@nixpkgs.nixlore.dev> <294280.rc1643549631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294280#discussion_r1644095214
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

I am hearing for the first time that this is SDL related. How does it come?
