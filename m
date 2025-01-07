From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 07 Jan 2025 11:20:24 +0000
Message-ID: <369283.rc1905309147@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1905309147
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/polylux.nix b/pkgs/development/typst-packages/polylux.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildTypstPackage rec {
> +  pname = "polylux";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "andreasKroepelin";
> +    repo = "polylux";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
