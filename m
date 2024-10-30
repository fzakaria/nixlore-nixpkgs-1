From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Wed, 30 Oct 2024 18:27:16 +0000
Message-ID: <350177.rc1823182357@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1822700853@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1822700853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1823182357
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    vulkan-loader
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir --parents "$out"
> +    cp --recursive * "$out"

Does NixOS not come with GNU tools by default? Please include a rationale for why this would be a good idea.
