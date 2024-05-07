From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] committed: init at 1.0.20
Date: Tue, 07 May 2024 13:45:25 +0000
Message-ID: <305037.rc1592514276@nixpkgs.nixlore.dev>
In-Reply-To: <305037.rc1590861232@nixpkgs.nixlore.dev>
References: <305037@nixpkgs.nixlore.dev> <305037.rc1590861232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305037#discussion_r1592514276
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/committed/package.nix b/pkgs/by-name/co/committed/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +  cargoHash = "sha256-AmAEGVWq6KxLtiHDGIFVcoP1Wck8z+P9mnDy0SSSJNM=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +
> +  passthru = {
> +    tests.version = testers.testVersion { package = committed; };
> +    updateScript = nix-update-script { };

@astro What do you think? Can you help me to clarify this?
