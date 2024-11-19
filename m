From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 19 Nov 2024 17:18:40 +0000
Message-ID: <332699.rc1848757402@nixpkgs.nixlore.dev>
In-Reply-To: <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.patch.ee64681a635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1848757402
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/taler/exchange.nix b/nixos/modules/services/finance/taler/exchange.nix
> @@ -0,0 +1,148 @@
> [...]
> +                You must provide `MASTER_PUBLIC_KEY` with the public part of your master key.
> +
> +                This will be used by the auditor service to get information about the exchange.
> +                For more information, see https://docs.taler.net/taler-auditor-manual.html#initial-configuration
> +
> +                To generate this key, you must run `taler-exchange-offline setup`. It will print the public key.
> +              '';
> +              defaultText = "None, you must set this yourself.";

I think https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825236882 applies here as well
