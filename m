From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jinja-lsp: init at 0.1.81
Date: Thu, 18 Jul 2024 13:01:16 +0000
Message-ID: <328144.rc1682797374@nixpkgs.nixlore.dev>
In-Reply-To: <328144.patch.b07d6ee28f64@nixpkgs.nixlore.dev>
References: <328144@nixpkgs.nixlore.dev> <328144.patch.b07d6ee28f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328144#discussion_r1682797374
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja-lsp/package.nix b/pkgs/by-name/ji/jinja-lsp/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "jinja-lsp";
> +  version = "0.1.81";
> +
> +  src = fetchFromGitHub {
> +    owner = "uros-5";
> +    repo = "jinja-lsp";
> +    rev = "ce972c4bf3fad4da5a91b50610dd40823119ddd0";

```suggestion
    rev = "v${version}";
```
