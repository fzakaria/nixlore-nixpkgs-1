From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.94.1 -> 0.95.0
Date: Wed, 26 Jun 2024 10:27:38 +0000
Message-ID: <322608.rc1654551143@nixpkgs.nixlore.dev>
In-Reply-To: <322608.patch.9050404e910e@nixpkgs.nixlore.dev>
References: <322608@nixpkgs.nixlore.dev> <322608.patch.9050404e910e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322608#discussion_r1654551143
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/polars.nix b/pkgs/shells/nushell/plugins/polars.nix
> @@ -1,20 +1,20 @@
> [...]
> +, rustPlatform
> +, openssl
> +, nushell
> +, pkg-config
> +, IOKit
> +, Foundation
> +, nix-update-script
> +,

If you're going to reformat code, please do so in a separate commit from any other changes.
