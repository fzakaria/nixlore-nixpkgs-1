From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Tue, 07 Jan 2025 11:20:15 +0000
Message-ID: <369283.rc1905309013@nixpkgs.nixlore.dev>
In-Reply-To: <369283@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1905309013
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,46 @@
> [...]
> +buildTypstPackage rec {
> +  pname = "cetz";
> +  version = "0.2.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "cetz-package";
> +    repo = "cetz";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
