From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polaris: 0.14.2 -> 0.14.3
Date: Tue, 01 Oct 2024 04:35:58 +0000
Message-ID: <345614.rc1782097653@nixpkgs.nixlore.dev>
In-Reply-To: <345614.patch.6bac8718325b@nixpkgs.nixlore.dev>
References: <345614@nixpkgs.nixlore.dev> <345614.patch.6bac8718325b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345614#discussion_r1782097653
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
> @@ -31,15 +30,7 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      name = "bump-time-crate.patch";
> -      url = "https://github.com/agersant/polaris/commit/f625c57d203bdd3f2d7fcd99ccce1032f04d9b91.patch";
> -      hash = "sha256-ICScYbSv4sCMbfZN2thhZMXGPcDX89xIhZqBJpGOzrY=";
> -    })
> -  ];
> -
> -  cargoHash = "sha256-PnNLSL6YIpM6b3+oCh2eNRNPpCKyvnWEW7uNaYTKzAU=";
> +  cargoHash = "sha256-Z3AbYtdNAyKT5EuGtCktEg0fxs/gpKdsrttRkxZhLAU";

```suggestion
  cargoHash = "sha256-HTqsghjfSjwOaN/ApPFvWVEoquZzE3MYzULkhUOXIWI=";
```

I have tried to build this package, but nix said that `cargoHash` should be `sha256-HTqsghjfSjwOaN/ApPFvWVEoquZzE3MYzULkhUOXIWI=`.
