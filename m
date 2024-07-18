From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jinja-lsp: init at 0.1.81
Date: Thu, 18 Jul 2024 13:02:02 +0000
Message-ID: <328144.rc1682798483@nixpkgs.nixlore.dev>
In-Reply-To: <328144.patch.b07d6ee28f64@nixpkgs.nixlore.dev>
References: <328144@nixpkgs.nixlore.dev> <328144.patch.b07d6ee28f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328144#discussion_r1682798483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jinja-lsp/package.nix b/pkgs/by-name/ji/jinja-lsp/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "ce972c4bf3fad4da5a91b50610dd40823119ddd0";
> +    hash = "sha256-6qv1w48tjcBmZzZpeahBsrMgFhKw9sTzvR2A8qeIIGo=";
> +  };
> +
> +  cargoHash = "sha256-F+Gof+muTsQ4V465dW27U51ZsbD7smycY+P2WAeKGLs=";
> +
> +  meta = with lib; {
> +    description = "Language Server for jinja";

```suggestion
    changelog = "https://github.com/uros-5/jinja-lsp/releases/tag/v${version}";
    description = "Language Server for jinja";
```
