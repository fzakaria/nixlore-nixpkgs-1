From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Sat, 27 Jul 2024 00:28:57 +0000
Message-ID: <326623.rc1693706900@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693662503@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693662503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693706900
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,116 @@
> [...]
>        isSystemUser = true;
>        uid = config.ids.uids.openvpn;
>        group = "openvpn";
>      };
>  
> -    users.groups.openvpn = {
> -      gid = config.ids.gids.openvpn;
> +    users.groups.openvpn = { gid = config.ids.gids.openvpn; };

Don't think that it is a requirement now, but since it was part of the previous module version, I kept it
