From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia-sq: 1.1.0 -> 1.3.0
Date: Sun, 23 Mar 2025 15:56:58 +0000
Message-ID: <392424.rc2009151989@nixpkgs.nixlore.dev>
In-Reply-To: <392424.patch.a7c2773f5028@nixpkgs.nixlore.dev>
References: <392424@nixpkgs.nixlore.dev> <392424.patch.a7c2773f5028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392424#discussion_r2009151989
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -10,22 +10,23 @@
>    capnproto,
>    installShellFiles,
>    openssl,
> +  cacert,
>    sqlite,
>  }:
>  
>  rustPlatform.buildRustPackage rec {

migrating this package to use finalAttrs would be good
```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
