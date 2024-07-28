From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 28 Jul 2024 22:10:43 +0000
Message-ID: <330708.rc1694346196@nixpkgs.nixlore.dev>
In-Reply-To: <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev> <330708.patch.afb0b0ee5821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#discussion_r1694346196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/collabora-online.nix b/nixos/modules/services/web-apps/collabora-online.nix
> @@ -0,0 +1,1638 @@
> [...]
> +          anonymize_user_data = lib.mkOption {
> +            type = lib.types.bool;
> +            default = false;
> +            description = ''Enable to anonymize/obfuscate of user-data in logs. If default is true, it was forced at compile-time and cannot be disabled.'';
> +          };
> +
> +          anonymization_salt = lib.mkOption {
> +            type = lib.types.ints.unsigned; # NOTE: the biggest int Nix accepts is 2^63 - 1

Why not use str then?
