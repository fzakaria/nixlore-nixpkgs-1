From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:46:08 +0000
Message-ID: <385145.rc1986341288@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986341288
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.md b/nixos/modules/services/web-apps/opencloud.md
> @@ -0,0 +1,110 @@
> [...]
> +encouraged to use a secrets manager like sops-nix or agenix.
> +
> +Be careful not to write files containing secrets to the globally readable nix
> +store.
> +
> +Please note that current NixOS module for OpenCloud is configured to run in
> +`fullstack` mode, which starts all the services for OpenCloud in a single
> +instance, in so called supervised mode. This will start multiple OpenCloud

Fullstack or supervisor mode?
