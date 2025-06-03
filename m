From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fish-lsp: 1.0.8-4 -> 1.0.9-1
Date: Tue, 03 Jun 2025 19:27:32 +0000
Message-ID: <409806.rc2124733910@nixpkgs.nixlore.dev>
In-Reply-To: <409806.patch.8028dbc66b18@nixpkgs.nixlore.dev>
References: <409806@nixpkgs.nixlore.dev> <409806.patch.8028dbc66b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409806#discussion_r2124733910
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -13,20 +13,21 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "ndonfris";
>      repo = "fish-lsp";
> -    tag = "v${version}";
> -    hash = "sha256-rtogxbcnmOEFT1v7aK+pzt9Z4B2O4rFwH3pTNVLTxiA=";
> +
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
