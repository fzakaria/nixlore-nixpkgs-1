From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Mon, 05 Jan 2026 09:28:22 +0000
Message-ID: <416720.rc2660825141@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2659817229@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2659817229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2660825141
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -2,160 +2,177 @@
> [...]
> +        "tcp"
> +        "udp"
> +      ]
> +    ))
> +    (assertValueOneOf "ReadEtcHosts" boolValues)
> +    (assertValueOneOf "ResolveUnicastSingleLabel" boolValues)
> +    (assertInt "StaleRetentionSec")
> +  ];

Thanks for the feedback, I will push the requested changes in a few hours.
