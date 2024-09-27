From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Fri, 27 Sep 2024 03:55:45 +0000
Message-ID: <343184.rc1777975946@nixpkgs.nixlore.dev>
In-Reply-To: <343184.patch.af4720c14d86@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.patch.af4720c14d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1777975946
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lsp-ai";
> +  version = "0.7.0";
> +  src = fetchFromGitHub {
> +    owner = "SilasMarvin";
> +    repo = "lsp-ai";
> +    rev = "release/v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
