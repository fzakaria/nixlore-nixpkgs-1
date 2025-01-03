From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-msrv: 0.16.2 -> 0.17.1
Date: Fri, 03 Jan 2025 11:33:43 +0000
Message-ID: <369746.rc1901701401@nixpkgs.nixlore.dev>
In-Reply-To: <369746.rc1901630284@nixpkgs.nixlore.dev>
References: <369746@nixpkgs.nixlore.dev> <369746.rc1901630284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369746#discussion_r1901701401
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6820,7 +6820,7 @@ with pkgs;
>      zig = buildPackages.zig_0_12;
>      inherit (darwin.apple_sdk.frameworks) CoreServices Security;
>    };
> -  cargo-msrv = callPackage ../development/tools/rust/cargo-msrv {
> +  cargo-msrv = callPackage ../by-name/ca/cargo-msrv/package.nix {
>      inherit (darwin.apple_sdk.frameworks) Security;

I will try this and let you guys know if this works.
