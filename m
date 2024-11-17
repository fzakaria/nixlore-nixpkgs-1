From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Sun, 17 Nov 2024 11:03:48 +0000
Message-ID: <353651.rc1845410003@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1828343143@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1828343143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1845410003
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,165 @@
> [...]
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        PrivateDevices = true;
> +        PrivateMounts = true;
> +        PrivateUsers = true;
> +        RestrictAddressFamilies = [
> +          "AF_INET"
> +          "AF_INET6"

Done
