From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] almo: init at 0.9.5-alpha
Date: Wed, 25 Sep 2024 08:49:30 +0000
Message-ID: <343864.rc1774829933@nixpkgs.nixlore.dev>
In-Reply-To: <343864.patch.96c1b45b72b4@nixpkgs.nixlore.dev>
References: <343864@nixpkgs.nixlore.dev> <343864.patch.96c1b45b72b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343864#discussion_r1774829933
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/almo/package.nix b/pkgs/by-name/al/almo/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    python312Packages.pybind11
> +  ];
> +
> +  buildPhase = ''
> +    make all
> +  '';
> +
> +  installPhase = ''

please add `runHook preInstall` and `runHook postInstall`
