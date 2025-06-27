From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/openthread-border-router
Date: Fri, 27 Jun 2025 13:43:15 +0000
Message-ID: <417435.rc2172079409@nixpkgs.nixlore.dev>
In-Reply-To: <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
References: <417435@nixpkgs.nixlore.dev> <417435.patch.5b7f9958a9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417435#discussion_r2172079409
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    "-DOTBR_DHCP6_PD=ON"
> +    "-DOTBR_DNS_UPSTREAM_QUERY=ON"
> +    "-DOTBR_DNSSD_DISCOVERY_PROXY=ON"
> +    "-DOTBR_SRP_SERVER_AUTO_ENABLE=ON"
> +    "-DOTBR_SRP_ADVERTISING_PROXY=ON"
> +    "-DOTBR_TELEMETRY_DATA_API=ON"
> +    "-DOTBR_DBUS=ON"
> +    "-DOTBR_POWER_CALIBRATION=ON"

This is already [on by default](https://github.com/openthread/ot-br-posix/blob/db75f677ea92019e4de35d498fa65da2a37cbcd3/etc/cmake/options.cmake#L187-L192)
