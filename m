From: "nilathedragon" <nilathedragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.discord-rpc: init at 5.1
Date: Mon, 09 Jun 2025 09:37:18 +0000
Message-ID: <415147.rc2135398737@nixpkgs.nixlore.dev>
In-Reply-To: <415147.patch.9d83bd0f729a@nixpkgs.nixlore.dev>
References: <415147@nixpkgs.nixlore.dev> <415147.patch.9d83bd0f729a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415147#discussion_r2135398737
X-GitHub-Login: nilathedragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/discord-rpc/default.nix b/pkgs/development/python-modules/discord-rpc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-y26HRewGV9G+rjTYfD5xgCUdze9n+reL1aqg5DcIxGg=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  pythonImportsCheck = [ "discordrpc" ];
> +
> +  passthru.updateScript = nix-update-script { };

Oh I thought this was necessary for auto updating! I'll get rid of it.
