From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.tun2socks: init module
Date: Mon, 16 Dec 2024 09:00:08 +0000
Message-ID: <348055.rc1886429017@nixpkgs.nixlore.dev>
In-Reply-To: <348055.rc1870838588@nixpkgs.nixlore.dev>
References: <348055@nixpkgs.nixlore.dev> <348055.rc1870838588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348055#discussion_r1886429017
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tun2socks.nix b/nixos/modules/services/networking/tun2socks.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +      package = lib.mkPackageOption pkgs "tun2socks" { };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.tun2socks = {
> +      description = "tun2socks";

sounds good. removed
