From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Thu, 12 Sep 2024 09:39:28 +0000
Message-ID: <341219.rc1756511138@nixpkgs.nixlore.dev>
In-Reply-To: <341219.rc1756509150@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev> <341219.rc1756509150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#discussion_r1756511138
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
> @@ -264,83 +81,39 @@ in buildFHSEnv rec {
> [...]
> -    WARNING: Steam is not set up. Add the following options to /etc/nixos/configuration.nix
> -    and then run \`sudo nixos-rebuild switch\`:
> -    {
> -      hardware.graphics.enable32Bit = true;
> -      hardware.pulseaudio.support32Bit = true;
> -    }
> -    **
> -    EOF

I don't think this check has actually ever worked properly tbh.
