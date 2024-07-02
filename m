From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create jupyterlab execute time
Date: Tue, 02 Jul 2024 11:35:20 +0000
Message-ID: <316237.rc1662359498@nixpkgs.nixlore.dev>
In-Reply-To: <316237.patch.90cb9fa187df@nixpkgs.nixlore.dev>
References: <316237@nixpkgs.nixlore.dev> <316237.patch.90cb9fa187df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316237#discussion_r1662359498
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterlab-execute-time/default.nix b/pkgs/development/python-modules/jupyterlab-execute-time/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  # has no tests
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "jupyterlab_execute_time" ];
> +
> +  meta = with lib; {

Better to avoid `with lib;`
