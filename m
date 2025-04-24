From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sarif-converter: init at 0.9.4
Date: Thu, 24 Apr 2025 03:55:42 +0000
Message-ID: <400882.rc2057430447@nixpkgs.nixlore.dev>
In-Reply-To: <400882.patch.df948434d7a9@nixpkgs.nixlore.dev>
References: <400882@nixpkgs.nixlore.dev> <400882.patch.df948434d7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400882#discussion_r2057430447
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sarif-converter/package.nix b/pkgs/by-name/sa/sarif-converter/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/main $out/bin/sarif-converter
> +  '';
> +
> +  doCheck = true;
> +

consider adding versionCheckHook? also nix-update-script?
