From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asm-lsp: init at v0.4.2
Date: Sun, 22 Oct 2023 21:27:01 +0000
Message-ID: <262602.rc1367972146@nixpkgs.nixlore.dev>
In-Reply-To: <262602.patch.4e6f9775819f@nixpkgs.nixlore.dev>
References: <262602@nixpkgs.nixlore.dev> <262602.patch.4e6f9775819f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262602#discussion_r1367972146
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    [
> +      openssl
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +    ];
> +
> +  cargoHash = "sha256-szchvIraeZEHDQSObtXLMZY0gFSg2vShorSSuSLL6MU=";

```suggestion
  cargoHash = "sha256-x8Cj39Wki+pdoNIO8QPGK29KFJrHtDMoZJIXFEldno0=";
```
