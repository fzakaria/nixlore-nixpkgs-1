From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo-cli: add shell completions
Date: Mon, 12 May 2025 00:39:38 +0000
Message-ID: <406291.rc2083670885@nixpkgs.nixlore.dev>
In-Reply-To: <406291.rc2083666180@nixpkgs.nixlore.dev>
References: <406291@nixpkgs.nixlore.dev> <406291.rc2083666180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406291#discussion_r2083670885
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
> @@ -37,6 +45,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    in
> +    ''
> +      installShellCompletion --cmd fj \
> +        --bash <(${emulator} $out/bin/fj completion bash) \
> +        --fish <(${emulator} $out/bin/fj completion fish) \
> +        --zsh <(${emulator} $out/bin/fj completion zsh)
> +    ''
> +  );

is it good now?
