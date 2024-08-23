From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-greeter: unstable-2023-11-08 -> 1.0.0-alpha.1
Date: Fri, 23 Aug 2024 22:32:56 +0000
Message-ID: <335386.rc1729574291@nixpkgs.nixlore.dev>
In-Reply-To: <335386.patch.9af73fdd5b0d@nixpkgs.nixlore.dev>
References: <335386@nixpkgs.nixlore.dev> <335386.patch.9af73fdd5b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335386#discussion_r1729574291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-greeter/package.nix b/pkgs/by-name/co/cosmic-greeter/package.nix
> @@ -46,8 +61,15 @@ rustPlatform.buildRustPackage rec {
> [...]
>      "bin-src"
>      "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-greeter"
> +    "--set"
> +    "daemon-src"
> +    "target/${rust.lib.toRustTargetSpecShort stdenv.hostPlatform}/release/cosmic-greeter-daemon"
>    ];
>  
> +   postPatch = ''

```suggestion
  postPatch = ''
```
