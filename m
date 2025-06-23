From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jjk.jjk: init at 0.8.1
Date: Mon, 23 Jun 2025 16:43:33 +0000
Message-ID: <419028.rc2162043294@nixpkgs.nixlore.dev>
In-Reply-To: <419028.patch.6b2da9943d08@nixpkgs.nixlore.dev>
References: <419028@nixpkgs.nixlore.dev> <419028.patch.6b2da9943d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419028#discussion_r2162043294
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix b/pkgs/applications/editors/vscode/extensions/jjk.jjk/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +    cp -r node_modules/@vscode/codicons/dist/* dist/codicons/
> +
> +    vsce package --allow-star-activation --out ./${name}-${version}.vsix
> +
> +    mkdir -p unpacked
> +    unzip ./${name}-${version}.vsix 'extension/*' -d ./unpacked
> +
> +    echo ${fakeeditorPkg}

why this?
