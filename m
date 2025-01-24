From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-rs: 0.3.2 -> 0.4.0
Date: Fri, 24 Jan 2025 11:13:15 +0000
Message-ID: <375942.rc1928521939@nixpkgs.nixlore.dev>
In-Reply-To: <375942.patch.950d12c253b7@nixpkgs.nixlore.dev>
References: <375942@nixpkgs.nixlore.dev> <375942.patch.950d12c253b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375942#discussion_r1928521939
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
> @@ -111,19 +104,12 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    ++ lib.optionals mklSupport [ mkl ];
>  
> -  cargoBuildFlags =
> -    [
> -      # This disables the plotly crate which fails to build because of the kaleido feature requiring
> -      # network access at build-time.
> -      # See https://github.com/NixOS/nixpkgs/pull/323788#issuecomment-2206085825
> -      "--no-default-features"

So this is not relevant anymore?
