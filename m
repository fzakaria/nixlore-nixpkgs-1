From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Colcon
Date: Sun, 06 Apr 2025 08:55:10 +0000
Message-ID: <396406.rc2030086472@nixpkgs.nixlore.dev>
In-Reply-To: <396406.rc2029954340@nixpkgs.nixlore.dev>
References: <396406@nixpkgs.nixlore.dev> <396406.rc2029954340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396406#discussion_r2030086472
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon/default.nix b/pkgs/development/python-modules/colcon/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    python-dateutil
> +    pyyaml
> +    empy
> +    distlib
> +    packaging
> +  ];
> +
> +  checkInputs = [

done
