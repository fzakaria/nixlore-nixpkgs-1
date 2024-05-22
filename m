From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 12:25:18 +0000
Message-ID: <312268.rc1609856734@nixpkgs.nixlore.dev>
In-Reply-To: <312268.rc1609462661@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.rc1609462661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1609856734
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -69,6 +75,19 @@ in {
>        '';
>      };
>  
> +    extraPackages = lib.mkOption {

> Does this not get used for multilib as well?

Sorry, I don't understand your question. Could you please describe it in detail.
