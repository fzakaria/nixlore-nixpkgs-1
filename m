From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fish: allow disabling completion generation
Date: Fri, 20 Jun 2025 05:29:58 +0000
Message-ID: <418328.rc2158082124@nixpkgs.nixlore.dev>
In-Reply-To: <418328.patch.3045cecacf56@nixpkgs.nixlore.dev>
References: <418328@nixpkgs.nixlore.dev> <418328.patch.3045cecacf56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418328#discussion_r2158082124
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -72,6 +72,14 @@ in
>          '';
>        };
>  
> +      completions.enable = lib.mkOption {

I don't use fish personally, but since we already have `vendor.completions.enable`, I think this option should be named something like `manCompletions` to make its scope clearer.
