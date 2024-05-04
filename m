From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sat, 04 May 2024 02:20:53 +0000
Message-ID: <307808.rc1589856292@nixpkgs.nixlore.dev>
In-Reply-To: <307808.rc1589852104@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev> <307808.rc1589852104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#discussion_r1589856292
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/quickwit.nix b/nixos/tests/quickwit.nix
> @@ -0,0 +1,20 @@
> [...]
> +  name = "quickwit";
> +
> +  nodes.machine = { config, pkgs, ... }: {
> +    services.quickwit = {
> +      enable = true;
> +      settings = {
> +        Listen = "127.0.0.1";
> +        Port = 7280;

I fixed this
