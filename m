From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Mon, 15 Jan 2024 09:36:21 +0000
Message-ID: <266467.rc1452128804@nixpkgs.nixlore.dev>
In-Reply-To: <266467.rc1395864994@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.rc1395864994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1452128804
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    check = self.overridePythonAttrs (_: { doCheck = true; });
> +  };
> +
> +  pythonImportsCheck = [ "orbax.checkpoint" ];
> +
> +  meta = with lib; {
> +    description = "Orbax Checkpoint";
> +    homepage = "https://pypi.org/project/orbax-checkpoint";

Included !
