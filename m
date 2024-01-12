From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Fri, 12 Jan 2024 18:54:39 +0000
Message-ID: <267064.rc1450815513@nixpkgs.nixlore.dev>
In-Reply-To: <267064.rc1438919558@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.rc1438919558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1450815513
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitbox/default.nix b/pkgs/applications/blockchains/bitbox/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    ./desktop.patch
> +    ./genassets.patch
> +  ];
> +
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    ln -s ${web} frontends/web/build

I got it now, ef353ff1dfb1be7052ba92e454a5eaa81cbef93b.
Great suggestion! Thank you!
