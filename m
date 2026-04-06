From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/vaultwarden-litestream: init
Date: Mon, 06 Apr 2026 18:59:57 +0000
Message-ID: <421944.rc3041138866@nixpkgs.nixlore.dev>
In-Reply-To: <421944.rc3040613387@nixpkgs.nixlore.dev>
References: <421944@nixpkgs.nixlore.dev> <421944.rc3040613387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421944#discussion_r3041138866
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/litestream.nix b/nixos/tests/litestream.nix
> @@ -11,38 +15,45 @@
>        services.litestream = {
>          enable = true;
>          settings = {
> +          socket = {
> +            enabled = true;
> +            path = "${socketPath}";

Thank you. Fixed in 352d41c
