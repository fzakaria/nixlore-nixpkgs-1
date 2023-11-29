From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenly-cli: init at 0.2.3
Date: Wed, 29 Nov 2023 01:36:19 +0000
Message-ID: <270678.rc1408610348@nixpkgs.nixlore.dev>
In-Reply-To: <270678.patch.9c4dd01dea63@nixpkgs.nixlore.dev>
References: <270678@nixpkgs.nixlore.dev> <270678.patch.9c4dd01dea63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270678#discussion_r1408610348
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenly-cli/package.nix b/pkgs/by-name/sc/screenly-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Command Line Interface (CLI) for Screenly.";
> +    homepage = "https://github.com/Screenly/cli";
> +    license = lib.licenses.mit;
> +    mainProgram = "screenly";
> +    platforms = lib.platforms.unix;

I think that's added automatically by `buildRustPackage`.
