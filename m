From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Sat, 26 Jul 2025 11:55:27 +0000
Message-ID: <422479.rc2232865803@nixpkgs.nixlore.dev>
In-Reply-To: <422479.rc2232520306@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.rc2232520306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2232865803
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miraie-ac/default.nix b/pkgs/development/python-modules/miraie-ac/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    aiomqtt
> +    aiohttp
> +    certifi
> +  ];
> +
> +  pythonImportsCheck = [ "miraie_ac" ];
> +
> +  pythonRemoveDeps = [ "asyncio" ];

That landed in the wrong commit.
