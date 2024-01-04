From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3 documentation fix
Date: Thu, 04 Jan 2024 01:50:09 +0000
Message-ID: <278599.rc1441185863@nixpkgs.nixlore.dev>
In-Reply-To: <278599.patch.758c57bbc177@nixpkgs.nixlore.dev>
References: <278599@nixpkgs.nixlore.dev> <278599.patch.758c57bbc177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278599#discussion_r1441185863
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/i3.nix b/nixos/modules/services/x11/window-managers/i3.nix
> @@ -16,6 +16,9 @@ in
>        description = lib.mdDoc ''
>          Path to the i3 configuration file.
>          If left at the default value, $HOME/.i3/config will be used.
> +
> +        To pass in derivation paths from nix,

1. Too obfuscated
2. Too paternalistic
