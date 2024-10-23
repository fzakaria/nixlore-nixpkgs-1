From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.tun2socks: init module
Date: Wed, 23 Oct 2024 07:15:03 +0000
Message-ID: <348055.rc1812030448@nixpkgs.nixlore.dev>
In-Reply-To: <348055.rc1808970799@nixpkgs.nixlore.dev>
References: <348055@nixpkgs.nixlore.dev> <348055.rc1808970799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348055#discussion_r1812030448
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tun2socks.nix b/nixos/modules/services/networking/tun2socks.nix
> @@ -0,0 +1,105 @@
> [...]
> +  pkgs,
> +  ...
> +}:
> +let
> +  cfg = config.services.tun2socks;
> +  settingsFormat = pkgs.formats.yaml { };
> +in
> +with lib;

will remove it. just curious any place  to know the latest patterns like that.
