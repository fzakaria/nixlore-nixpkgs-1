From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.miraie-ac: init at 1.1.1
Date: Sat, 26 Jul 2025 03:55:21 +0000
Message-ID: <422479.rc2232520306@nixpkgs.nixlore.dev>
In-Reply-To: <422479.patch.fee4d7aa5fcf@nixpkgs.nixlore.dev>
References: <422479@nixpkgs.nixlore.dev> <422479.patch.fee4d7aa5fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422479#discussion_r2232520306
X-GitHub-Login: drupol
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

Please move this just before or after the dependencies attribute. Same in the other file.
