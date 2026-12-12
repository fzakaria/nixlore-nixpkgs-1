From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.restore: remove as deprecated
Date: Sat, 12 Dec 2026 02:38:02 +0000
Message-ID: <600115.rc4896348921@nixpkgs.nixlore.dev>
In-Reply-To: <600115.rc4869138891@nixpkgs.nixlore.dev>
References: <600115@nixpkgs.nixlore.dev> <600115.rc4869138891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600115#discussion_r4896348921
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212023802.6NhX8Qsog9Tp7J0_O9Jnzdi67oHqpnr-3dw7zClUb6U@z>

> diff --git a/pkgs/by-name/ya/yazi/plugins/default.nix b/pkgs/by-name/ya/yazi/plugins/default.nix
> @@ -72,12 +75,22 @@ let
> [...]
> +  (extends plugins)
> +  (extends aliases)
> +  (extends (_: _: { inherit mkYaziPlugin; }))
> +  lib.makeExtensible
>  ]
> -// {
> -  inherit mkYaziPlugin;
> -}

should be a separate committ
