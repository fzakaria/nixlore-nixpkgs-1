From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 10 Mar 2025 15:50:18 +0000
Message-ID: <369283.rc1987574310@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1987574310
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
> @@ -47,9 +48,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    postInstall = ''
>      installManPage crates/typst-cli/artifacts/*.1
> -    installShellCompletion \
> -      crates/typst-cli/artifacts/typst.{bash,fish} \
> -      --zsh crates/typst-cli/artifacts/_typst
> +        installShellCompletion \
> +              crates/typst-cli/artifacts/typst.{bash,fish} \
> +                    --zsh crates/typst-cli/artifacts/_typst

Why are they indented this way?
