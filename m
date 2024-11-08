From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marktext: build from source
Date: Fri, 08 Nov 2024 07:47:09 +0000
Message-ID: <354253.rc1833852261@nixpkgs.nixlore.dev>
In-Reply-To: <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
References: <354253@nixpkgs.nixlore.dev> <354253.patch.68e8a6ef35c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354253#discussion_r1833852261
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +    mkdir -p $HOME/.node-gyp/${nodejs.version}
> +    echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
> +    ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
> +    export npm_config_nodedir=${nodejs}
> +
> +    mkdir -p node_modules/vscode-ripgrep/bin
> +    ln -sf ${lib.getExe ripgrep} node_modules/vscode-ripgrep/bin/rg
> +

This doesn't work.


```suggestion
```
