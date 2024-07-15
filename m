From: "Sail0rd" <Sail0rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create ansible gendoc
Date: Mon, 15 Jul 2024 15:21:19 +0000
Message-ID: <327352.rc1678006633@nixpkgs.nixlore.dev>
In-Reply-To: <327352.rc1677967472@nixpkgs.nixlore.dev>
References: <327352@nixpkgs.nixlore.dev> <327352.rc1677967472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327352#discussion_r1678006633
X-GitHub-Login: Sail0rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-gendoc/default.nix b/pkgs/development/python-modules/ansible-gendoc/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    gitpython
> +    typer
> +    giturlparse
> +  ];
> +
> +  doCheck = false;
> +
> +  postInstall = ''

Thanks a lot for your feedback, unfortunately I tried to specify the build system and it appears that this package rely on old version of other packages that aren't in nixpkgs and `pythonRelaxDeps` does not seem to work, I think I'll have to close the PR :/ but thanks for taking the time to review this :)
