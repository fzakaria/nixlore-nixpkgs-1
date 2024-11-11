From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Mon, 11 Nov 2024 08:55:33 +0000
Message-ID: <353890.rc1836158731@nixpkgs.nixlore.dev>
In-Reply-To: <353890.rc1832445223@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.rc1832445223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r1836158731
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,597 @@
> [...]
> +
> +      metricsPort = lib.mkOption {
> +        type = lib.types.nullOr lib.types.port;
> +        default = null;
> +        description = "Prometheus metrics listen port.";
> +      };
> +
> +      tomlConfig = lib.mkOption {

Hi,

You must understand that I deliberately did not put config because it leads to confusion or interpretation because this file is not at all necessary, only optional for certain use cases.
I don't really like the idea of ​​renaming it to config I prefer because I wouldn't want people to be misled about it.

Best Regards
