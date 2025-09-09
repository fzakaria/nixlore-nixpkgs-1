From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-config: prefer 'umask' over 'chmod'
Date: Tue, 09 Sep 2025 19:56:42 +0000
Message-ID: <308065.rc2334630106@nixpkgs.nixlore.dev>
In-Reply-To: <308065.rc2122225469@nixpkgs.nixlore.dev>
References: <308065@nixpkgs.nixlore.dev> <308065.rc2122225469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308065#discussion_r2334630106
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -87,7 +87,6 @@ with lib;
>                echo "metadata unavailable, trying again in 1s..."
>                sleep 1
>              done
> -            chmod 600 $RUNTIME_DIRECTORY/v1.json

any updates?
