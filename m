From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: hardcode pname values
Date: Wed, 03 Sep 2025 14:45:18 +0000
Message-ID: <413658.rc2319223649@nixpkgs.nixlore.dev>
In-Reply-To: <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
References: <413658@nixpkgs.nixlore.dev> <413658.patch.4febc8fce709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413658#discussion_r2319223649
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fishnet/package.nix b/pkgs/by-name/fi/fishnet/package.nix
> @@ -51,12 +51,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      versionCheckHook
>    ];
>    doInstallCheck = true;
> -  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
> +  versionCheckProgram = "${placeholder "out"}/bin/fishnet";

You don't need inline it here. It is the default since https://github.com/NixOS/nixpkgs/commit/befb2beebd2382aa9a6274b0fd609fbd872d8cc8

Please keep current code or simply dropping entire this line.
