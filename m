From: "vaisriv" <vaisriv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastf1: init at 3.6.0
Date: Mon, 03 Nov 2025 17:34:59 +0000
Message-ID: <418309.rc2487331391@nixpkgs.nixlore.dev>
In-Reply-To: <418309.rc2483158249@nixpkgs.nixlore.dev>
References: <418309@nixpkgs.nixlore.dev> <418309.rc2483158249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418309#discussion_r2487331391
X-GitHub-Login: vaisriv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastf1/default.nix b/pkgs/development/python-modules/fastf1/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    timple
> +    websockets
> +  ];
> +  pythonRelaxDeps = [ "websockets" ];
> +
> +  pythonImportsCheck = [ "fastf1" ];
> +
> +  passthru.updateScript = nix-update-script { };

i was unaware of this
