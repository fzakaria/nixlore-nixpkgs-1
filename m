From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.weather-card: 1.5.0 -> 1.5.0-unstable-2020-10-05
Date: Sun, 12 Jan 2025 14:38:12 +0000
Message-ID: <373200.rc1912466269@nixpkgs.nixlore.dev>
In-Reply-To: <373200.patch.e1af25de8294@nixpkgs.nixlore.dev>
References: <373200@nixpkgs.nixlore.dev> <373200.patch.e1af25de8294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373200#discussion_r1912466269
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/package.nix
> @@ -4,15 +4,15 @@
> [...]
> +  version = "1.5.0-unstable-2020-10-05";
>  
>    src = fetchFromGitHub {
>      owner = "bramkragten";
>      repo = "weather-card";
> -    tag = "v${version}";
> -    hash = "sha256-pod5cayaHP+4vgdBgBRMQ7szkyz9HLaKVJWQX36XdTY=";
> +    rev = "b020ae520c5cef5722478a190c819243b08e7316";

Just bump it to version 2.0.0b0 instead of to a rev.
