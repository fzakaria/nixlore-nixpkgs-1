From: "TakWolf" <TakWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pixel-font-knife: init at 0.0.7
Date: Sun, 24 Nov 2024 15:49:54 +0000
Message-ID: <354122.rc1855479992@nixpkgs.nixlore.dev>
In-Reply-To: <354122.rc1855478810@nixpkgs.nixlore.dev>
References: <354122@nixpkgs.nixlore.dev> <354122.rc1855478810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354122#discussion_r1855479992
X-GitHub-Login: TakWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pixel-font-knife/default.nix b/pkgs/development/python-modules/pixel-font-knife/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    pyyaml
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "pixel_font_knife" ];
> +
> +  passthru.updateScript = nix-update-script { };

I am not a direct user of nix, I am referring to the existing configuration.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/bdffont/default.nix#L30

I'm not sure how to modify it, can you modify it directly
