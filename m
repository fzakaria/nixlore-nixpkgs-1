From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 08:48:20 +0000
Message-ID: <287236.rc1487418730@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1484592158@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1484592158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487418730
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,383 @@
> [...]
> +
> +              suffix = mkOption {
> +                type = str;
> +                default = "-${name}";
> +                description = ''
> +                  Suffix to use for this further naming of the service pieces.
> +                '';
> +              };

it made more sense when there were 3 wrappers
