From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Wed, 04 Sep 2024 08:13:44 +0000
Message-ID: <332699.rc1743276381@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742717793@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742717793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1743276381
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/module.nix b/nixos/modules/services/taler/module.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +let
> +  settingsFormat = pkgs.formats.ini { };
> +  this = config.services.taler;
> +in
> +
> +{
> +  imports = [ ./exchange.nix ];

This has already been done (see [here](https://github.com/NixOS/nixpkgs/pull/332699/files#diff-7c411742b9908f3df53ed26638c28825bf5dc0886cd42f71e44c878783803829R1354))
