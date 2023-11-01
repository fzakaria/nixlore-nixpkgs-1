From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyterlab-git: 0.42.0 -> 0.50.0rc0
Date: Wed, 01 Nov 2023 10:37:22 +0000
Message-ID: <262742.rc1378635825@nixpkgs.nixlore.dev>
In-Reply-To: <262742.patch.8dcd50a29df5@nixpkgs.nixlore.dev>
References: <262742@nixpkgs.nixlore.dev> <262742.patch.8dcd50a29df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262742#discussion_r1378635825
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab-git/default.nix b/pkgs/development/python-modules/jupyterlab-git/default.nix
> @@ -72,5 +78,7 @@ buildPythonPackage rec {
>      homepage = "https://github.com/jupyterlab/jupyterlab-git";
>      license = with licenses; [ bsd3 ];
>      maintainers = with maintainers; [ chiroptical ];
> +    # https://github.com/jupyterlab/jupyterlab-git/issues/1245

[0.50.0a2](https://github.com/jupyterlab/jupyterlab-git/releases/tag/v0.50.0a2) supports jupyerlab-4
