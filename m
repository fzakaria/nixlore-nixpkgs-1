From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] baserow: 1.14.0 -> 1.28.0, baserow-front: init at 1.28.0, nixos/baserow: init, nixos/tests/baserow: init
Date: Tue, 12 Nov 2024 01:28:31 +0000
Message-ID: <324777.rc1837365805@nixpkgs.nixlore.dev>
In-Reply-To: <324777.patch.44bcef9c80ab@nixpkgs.nixlore.dev>
References: <324777@nixpkgs.nixlore.dev> <324777.patch.44bcef9c80ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324777#discussion_r1837365805
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baserow.nix b/nixos/modules/services/web-apps/baserow.nix
> @@ -0,0 +1,254 @@
> [...]
> +  };
> +  ui = cfg.package.ui;
> +  pythonPath = "${penv}/${cfg.package.python.sitePackages}/";
> +  defaultEnvironment = cfg.environment // {
> +    PYTHONPATH = pythonPath;
> +  };
> +<<<<<<< HEAD
> +=======

bad merge
