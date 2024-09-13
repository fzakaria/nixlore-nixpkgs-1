From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 13 Sep 2024 08:37:52 +0000
Message-ID: <332699.rc1758440304@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1742717163@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1742717163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1758440304
X-GitHub-Login: eljamm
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

Alright, I'll rename it to `cfg`, then.
