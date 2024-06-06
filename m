From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renovate: init at 37.393.0
Date: Thu, 06 Jun 2024 15:58:46 +0000
Message-ID: <317764.rc1629803005@nixpkgs.nixlore.dev>
In-Reply-To: <317764.rc1629671171@nixpkgs.nixlore.dev>
References: <317764@nixpkgs.nixlore.dev> <317764.rc1629671171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317764#discussion_r1629803005
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +    pushd node_modules/.pnpm/re2*/node_modules/re2
> +
> +    mkdir -p $HOME/.node-gyp/${nodejs.version}
> +    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
> +    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
> +    export npm_config_nodedir=${nodejs}
> +    npm run rebuild

updated https://github.com/NixOS/nixpkgs/compare/0ccf4380c5bd466993ae3853d8a05c757a5ecd17..f324b0fecd339ef697c8c9a05fdfbeb272f57568
