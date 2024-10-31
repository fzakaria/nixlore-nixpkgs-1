From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] daggerfall-unity: init at 1.1.1
Date: Thu, 31 Oct 2024 01:46:38 +0000
Message-ID: <350177.rc1823673055@nixpkgs.nixlore.dev>
In-Reply-To: <350177.rc1822700853@nixpkgs.nixlore.dev>
References: <350177@nixpkgs.nixlore.dev> <350177.rc1822700853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350177#discussion_r1823673055
X-GitHub-Login: SuperSandro2000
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

Those are the shorthands everyone uses all the time and everyone knows and IMO I first needed to think a lot what the longhands actually mean because they are uses so rarely.
