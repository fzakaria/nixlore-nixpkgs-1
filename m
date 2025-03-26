From: "Lykos153" <Lykos153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stellar-cli: init at 22.8.1
Date: Wed, 26 Mar 2025 03:00:43 +0000
Message-ID: <393075.rc2013312430@nixpkgs.nixlore.dev>
In-Reply-To: <393075.patch.130d85b5f765@nixpkgs.nixlore.dev>
References: <393075@nixpkgs.nixlore.dev> <393075.patch.130d85b5f765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393075#discussion_r2013312430
X-GitHub-Login: Lykos153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stellar-cli/package.nix b/pkgs/by-name/st/stellar-cli/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +      --bash <($out/bin/stellar completion --shell bash) \
> +      --fish <($out/bin/stellar completion --shell fish) \
> +      --zsh <($out/bin/stellar completion --shell zsh)
> +  '';
> +
> +  meta = {
> +    description = "CLI for Stellar developers ";
> +    homepage = "https://github.com/stellar/stellar-cli";

```suggestion
    homepage = "https://github.com/stellar/stellar-cli";
    changelog = "https://github.com/stellar/stellar-cli/releases/tag/v${finalAttrs.version}";

```
