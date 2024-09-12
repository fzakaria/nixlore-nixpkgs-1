From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-ui: init at 0.6.2
Date: Thu, 12 Sep 2024 12:08:00 +0000
Message-ID: <340662.rc1756730662@nixpkgs.nixlore.dev>
In-Reply-To: <340662.patch.061641eacf6f@nixpkgs.nixlore.dev>
References: <340662@nixpkgs.nixlore.dev> <340662.patch.061641eacf6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340662#discussion_r1756730662
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wireguard-ui/package.nix b/pkgs/by-name/wi/wireguard-ui/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    yarn
> +    fixup-yarn-lock
> +    nodejs
> +  ];
> +
> +  preConfigure = ''
> +    # This is what prepare_assets.sh do.
> +       export HOME=$(mktemp -d)

nit, indentation
