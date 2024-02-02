From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci-edit: init at 51-unstable-2023-04-11
Date: Fri, 02 Feb 2024 09:13:22 +0000
Message-ID: <279127.rc1475772452@nixpkgs.nixlore.dev>
In-Reply-To: <279127.rc1474982377@nixpkgs.nixlore.dev>
References: <279127@nixpkgs.nixlore.dev> <279127.rc1474982377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279127#discussion_r1475772452
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ci-edit/package.nix b/pkgs/by-name/ci/ci-edit/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    setuptools
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/bin/ci.py $out/bin/ci_edit

I've added `we` as an additional symlink. I find it rather confusing they name it this way in the install script.
