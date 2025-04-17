From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: move to by-name, cleanup
Date: Thu, 17 Apr 2025 09:15:17 +0000
Message-ID: <399424.rc2048565923@nixpkgs.nixlore.dev>
In-Reply-To: <399424.rc2048564374@nixpkgs.nixlore.dev>
References: <399424@nixpkgs.nixlore.dev> <399424.rc2048564374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399424#discussion_r2048565923
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
> @@ -37,7 +35,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "dev"
>    ];
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;

The darwin frameworks are now automatically provided by `stdenv`.
