From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Fri, 20 Jun 2025 08:45:54 +0000
Message-ID: <413422.rc2158378302@nixpkgs.nixlore.dev>
In-Reply-To: <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.patch.29dbbe36adcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2158378302
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -55,6 +55,20 @@ let
> [...]
> +    "profile"
> +    "provisioning_api"
> +    "settings"
> +    "theming"
> +    "twofactor_backupcodes"
> +    "viewer"
> +    "workflowengine"
> +  ];

This list should be read from the package: https://github.com/nextcloud/server/blob/2606f7b7dde9b3f252cc7d97fc7b285640e2c659/core/shipped.json#L101-L115
