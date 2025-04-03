From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libcdio: refactor
Date: Thu, 03 Apr 2025 17:58:22 +0000
Message-ID: <393134.rc2027498622@nixpkgs.nixlore.dev>
In-Reply-To: <393134.rc2024285787@nixpkgs.nixlore.dev>
References: <393134@nixpkgs.nixlore.dev> <393134.rc2024285787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393134#discussion_r2027498622
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcdio/package.nix b/pkgs/by-name/li/libcdio/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = with lib; {

added
