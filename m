From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: Conform to ShellCheck
Date: Wed, 15 Oct 2025 18:53:18 +0000
Message-ID: <384207.rc2433627080@nixpkgs.nixlore.dev>
In-Reply-To: <384207.rc2424597159@nixpkgs.nixlore.dev>
References: <384207@nixpkgs.nixlore.dev> <384207.rc2424597159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384207#discussion_r2433627080
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -198,14 +198,14 @@ let
> [...]
> -      --setenv PRIVATE_USERS="$PRIVATE_USERS" \
> -      --setenv HOST_BRIDGE="$HOST_BRIDGE" \
> -      --setenv HOST_ADDRESS="$HOST_ADDRESS" \
> -      --setenv LOCAL_ADDRESS="$LOCAL_ADDRESS" \
> -      --setenv HOST_ADDRESS6="$HOST_ADDRESS6" \
> -      --setenv LOCAL_ADDRESS6="$LOCAL_ADDRESS6" \
> -      --setenv HOST_PORT="$HOST_PORT" \
> +      --setenv PRIVATE_NETWORK="''${PRIVATE_NETWORK-}" \

Ah, my bad. I thought this was grabbing a nix variable. Nvm.
