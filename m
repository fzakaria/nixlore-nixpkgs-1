From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualboxGuestAdditions: Additional 7.1.4 fixes
Date: Thu, 19 Dec 2024 03:58:42 +0000
Message-ID: <366080.rc1891100309@nixpkgs.nixlore.dev>
In-Reply-To: <366080.rc1890915555@nixpkgs.nixlore.dev>
References: <366080@nixpkgs.nixlore.dev> <366080.rc1890915555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366080#discussion_r1891100309
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -73,6 +83,18 @@ in
> [...]
> +      type = lib.types.bool;
> +      description = "Whether to verbose logging for guest services.";
> +    };
> +
> +    vboxsf = lib.mkOption {
> +      default = true;
> +      type = lib.types.bool;
> +      description = "Whether to lodad vboxsf";

Thx. The spelling is now fixed.
