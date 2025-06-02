From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-config: prefer 'umask' over 'chmod'
Date: Mon, 02 Jun 2025 21:50:52 +0000
Message-ID: <308065.rc2122225469@nixpkgs.nixlore.dev>
In-Reply-To: <308065.patch.624915925b2b@nixpkgs.nixlore.dev>
References: <308065@nixpkgs.nixlore.dev> <308065.patch.624915925b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308065#discussion_r2122225469
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -87,7 +87,6 @@ with lib;
>                echo "metadata unavailable, trying again in 1s..."
>                sleep 1
>              done
> -            chmod 600 $RUNTIME_DIRECTORY/v1.json

I guess, I have now the right setup in nixos-anywhere to test this automatically.
