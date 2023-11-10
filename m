From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/navidrome: add openPort option
Date: Fri, 10 Nov 2023 03:26:37 +0000
Message-ID: <265464.rc1388832952@nixpkgs.nixlore.dev>
In-Reply-To: <265464.patch.bf22b6583df6@nixpkgs.nixlore.dev>
References: <265464@nixpkgs.nixlore.dev> <265464.patch.bf22b6583df6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265464#discussion_r1388832952
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -28,10 +28,17 @@ in {
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc "Whether to open the firewall port for NaviDrome";

NaviDrome -> Navidrome, or the following suggestion:
```suggestion
        description = lib.mdDoc "Whether to open the TCP port in the firewall";
```
