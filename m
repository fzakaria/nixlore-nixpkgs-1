From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.119.1 -> 1.120.1
Date: Sat, 09 Nov 2024 22:36:15 +0000
Message-ID: <354083.rc1835538903@nixpkgs.nixlore.dev>
In-Reply-To: <354083.patch.ee1cffa25c45@nixpkgs.nixlore.dev>
References: <354083@nixpkgs.nixlore.dev> <354083.patch.ee1cffa25c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354083#discussion_r1835538903
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/immich.nix b/nixos/tests/web-apps/immich.nix
> @@ -13,7 +13,10 @@ import ../make-test-python.nix (
>            diskSize = 4096;
>          };
>  
> -        environment.systemPackages = with pkgs; [ immich-cli ];
> +        environment.systemPackages = with pkgs; [
> +          immich-cli
> +          jq

It seems like `jq` is not actually used.
