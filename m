From: "Gurjaka" <Gurjaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.qtile-bonsai: init at 0.4.0
Date: Tue, 26 Nov 2024 08:26:58 +0000
Message-ID: <356700.rc1858029132@nixpkgs.nixlore.dev>
In-Reply-To: <356700.rc1858013743@nixpkgs.nixlore.dev>
References: <356700@nixpkgs.nixlore.dev> <356700.rc1858013743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356700#discussion_r1858029132
X-GitHub-Login: Gurjaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  psutil,
> +  xcffib,
> +  pdm-backend,
> +  pytestCheckHook,
> +  pyside6,
> +  pyvirtualdisplay,
> +  qtile,
> +  extraPackages ? [ ],

they are necessary for package checks
