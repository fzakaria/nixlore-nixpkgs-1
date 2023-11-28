From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 28 Nov 2023 23:01:22 +0000
Message-ID: <270727.rc1408519316@nixpkgs.nixlore.dev>
In-Reply-To: <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.patch.60f529fc8277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408519316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
> @@ -72,6 +87,30 @@ in
> [...]
> +          Note: This is currently experimental. Only enable this option if you're
> +          confident that you can recover your system if it breaks.
> +        '';
> +      };
> +
> +      mutable = mkOption {
> +        type = types.bool;
> +        default = true;

If I set this to false, i must have configured /etc/machine-id otherwise strange things happen, right?
