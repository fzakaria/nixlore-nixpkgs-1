From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 15 Oct 2023 03:56:06 +0000
Message-ID: <261103.rc1359752715@nixpkgs.nixlore.dev>
In-Reply-To: <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev> <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#discussion_r1359752715
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +      --replace NVIM_APPNAME_VAR lvim \
> +      --replace RUNTIME_DIR_VAR \$HOME/.local/share/lvim \
> +      --replace CONFIG_DIR_VAR \$HOME/.config/lvim \
> +      --replace CACHE_DIR_VAR \$HOME/.cache/lvim \
> +      --replace BASE_DIR_VAR $out \
> +      --replace nvim ${neovim}/bin/nvim
> +
> +    echo ${ lib.strings.escapeShellArg globalConfig } > $out/global.lua

It is equivalent to install files on the root dir. 

Why?
