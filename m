From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 10 Sep 2024 11:59:35 +0000
Message-ID: <332699.rc1751814253@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742717163@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742717163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1751814253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/exchange.nix b/nixos/modules/services/taler/exchange.nix
> @@ -0,0 +1,184 @@
> [...]
> +  lib,
> +  config,
> +  pkgs,
> +  ...
> +}:
> +
> +let
> +  this = config.services.taler.exchange;

It is absolute standard to refer to the options defined in the same file with cfg unless there is a conflict or other things which make this not a good fit. I don't think we have that here.
