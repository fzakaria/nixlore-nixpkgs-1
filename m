From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: init
Date: Wed, 20 Nov 2024 17:24:22 +0000
Message-ID: <353651.rc1850720741@nixpkgs.nixlore.dev>
In-Reply-To: <353651.rc1850613378@nixpkgs.nixlore.dev>
References: <353651@nixpkgs.nixlore.dev> <353651.rc1850613378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353651#discussion_r1850720741
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
> @@ -0,0 +1,245 @@
> [...]
> +            description = ''
> +              Servers listed here will be used to gather public keys of other servers
> +              (notary trusted key servers).
> +
> +              Currently, conduwuit doesn't support inbound batched key requests, so
> +              this list should only contain other Synapse servers.
> +
> +              Example: `[ "matrix.org" "constellatory.net" "tchncs.de" ]`

No, I adapted it to fit the Nix syntax. This is how you declare array items in Nix.
