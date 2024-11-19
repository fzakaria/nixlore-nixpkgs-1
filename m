From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/redlib: format, add maintainer, add cfg.settings, use upstream systemd unit
Date: Tue, 19 Nov 2024 19:55:31 +0000
Message-ID: <345715.rc1848980342@nixpkgs.nixlore.dev>
In-Reply-To: <345715.patch.0f77709e0f82@nixpkgs.nixlore.dev>
References: <345715@nixpkgs.nixlore.dev> <345715.patch.0f77709e0f82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345715#discussion_r1848980342
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/redlib.nix b/nixos/tests/redlib.nix
> @@ -1,20 +1,26 @@
> [...]
>  
> -  nodes.machine = {
> -    services.redlib = {
> -      package = pkgs.redlib;
> -      enable = true;
> -      # Test CAP_NET_BIND_SERVICE
> -      port = 80;
> +    nodes.machine = {

The test could maybe set a setting, to ensure that the settings mechanic is covered.
