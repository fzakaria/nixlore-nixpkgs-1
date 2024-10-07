From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 07 Oct 2024 22:06:40 +0000
Message-ID: <326623.rc1790935414@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693662503@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693662503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1790935414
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

As for now, the ID is kept to maintain (some) backwards compatibility although a future PR may come later with the removal of this dependency on static IDs
