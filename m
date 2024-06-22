From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panvimdoc: init at 4.0.1
Date: Sat, 22 Jun 2024 22:42:24 +0000
Message-ID: <321839.rc1649807620@nixpkgs.nixlore.dev>
In-Reply-To: <321839.rc1649805547@nixpkgs.nixlore.dev>
References: <321839@nixpkgs.nixlore.dev> <321839.rc1649805547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321839#discussion_r1649807620
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/panvimdoc/package.nix b/pkgs/by-name/pa/panvimdoc/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +        pandoc
> +        vim
> +        neovim-unwrapped
> +      ]
> +    }
> +  '';
> +
> +  meta = {

Unfortunately, the script doesn't have a `--version` or `-v` flag (and doesn't output the version).
