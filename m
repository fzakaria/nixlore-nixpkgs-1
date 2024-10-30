From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lighthouse: add `package` option to service
Date: Wed, 30 Oct 2024 18:49:30 +0000
Message-ID: <285005.rc1823212029@nixpkgs.nixlore.dev>
In-Reply-To: <285005.patch.6b5d6b760e8f@nixpkgs.nixlore.dev>
References: <285005@nixpkgs.nixlore.dev> <285005.patch.6b5d6b760e8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285005#discussion_r1823212029
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/blockchain/ethereum/lighthouse.nix b/nixos/modules/services/blockchain/ethereum/lighthouse.nix
> @@ -207,12 +207,19 @@ in {
>          default = "";
>          example = "";
>        };
> +
> +      package = mkOption {

mkPackageOption will be nicer here
