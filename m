From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Extended frigate
Date: Tue, 06 Aug 2024 11:45:28 +0000
Message-ID: <332689.rc1705393900@nixpkgs.nixlore.dev>
In-Reply-To: <332689.patch.857bbd5a1da2@nixpkgs.nixlore.dev>
References: <332689@nixpkgs.nixlore.dev> <332689.patch.857bbd5a1da2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332689#discussion_r1705393900
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -120,6 +119,14 @@ in
> [...]
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether or not to open the required ports on the firewall.
> +      '';
> +    };

Move this below the `package` option, it is easy to overlook down here below `settings`.
