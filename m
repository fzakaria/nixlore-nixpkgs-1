From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Fri, 12 Jan 2024 06:53:24 +0000
Message-ID: <275195.rc1449924522@nixpkgs.nixlore.dev>
In-Reply-To: <275195.rc1449171019@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.rc1449171019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1449924522
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [
> +    "torchrl"
> +    "torchrl._torchrl"
> +  ];
> +
> +  # We have to delete the source because otherwise it is used intead the installed package.

Nice catch !
