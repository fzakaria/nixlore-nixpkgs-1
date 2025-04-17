From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: move to by-name, cleanup
Date: Thu, 17 Apr 2025 09:14:20 +0000
Message-ID: <399424.rc2048564374@nixpkgs.nixlore.dev>
In-Reply-To: <399424.patch.271061c86353@nixpkgs.nixlore.dev>
References: <399424@nixpkgs.nixlore.dev> <399424.patch.271061c86353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399424#discussion_r2048564374
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
> @@ -37,7 +35,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "dev"
>    ];
>  
> -  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;

Why is `Security` no longer required? What changed?
