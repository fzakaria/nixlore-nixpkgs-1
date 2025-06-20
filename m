From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add option enabledApps
Date: Fri, 20 Jun 2025 19:12:56 +0000
Message-ID: <413422.rc2159542252@nixpkgs.nixlore.dev>
In-Reply-To: <413422.rc2158378302@nixpkgs.nixlore.dev>
References: <413422@nixpkgs.nixlore.dev> <413422.rc2158378302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413422#discussion_r2159542252
X-GitHub-Login: 6543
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

ah nice! did not know that exists :tada:
