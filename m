From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rembg, rembg: init at 2.0.62
Date: Fri, 28 Mar 2025 08:54:56 +0000
Message-ID: <383654.rc2018173689@nixpkgs.nixlore.dev>
In-Reply-To: <383654.patch.0eb1ef86a53e@nixpkgs.nixlore.dev>
References: <383654@nixpkgs.nixlore.dev> <383654.patch.0eb1ef86a53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383654#discussion_r2018173689
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncer/default.nix b/pkgs/development/python-modules/asyncer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    anyio
> +    typing-extensions
> +  ];
> +
> +  pythonImportsCheck = [ "asyncer" ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

This is not needed for python packages I think.
