From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Fri, 05 Apr 2024 23:43:16 +0000
Message-ID: <287908.rc1554434846@nixpkgs.nixlore.dev>
In-Reply-To: <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev> <287908.patch.3f57efd27607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#discussion_r1554434846
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sillytavern/package.nix b/pkgs/by-name/si/sillytavern/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  if [ ! -d $_config_dir/optdiff/default/ ]; then
> +    echo "Creating $_config_dir/optdiff/default/"
> +    mkdir -p $_config_dir/optdiff/default/
> +  fi
> +
> +  cp -R $_SHAREPREFIX/publicc/* $_config_dir/optdiff/public
> +  cp -R $_SHAREPREFIX/defaultt/* $_config_dir/optdiff/default
> +

```suggestion
```
