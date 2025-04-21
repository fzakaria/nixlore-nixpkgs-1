From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exatorrent: init at 1.3.0
Date: Mon, 21 Apr 2025 13:43:44 +0000
Message-ID: <400526.rc2052400604@nixpkgs.nixlore.dev>
In-Reply-To: <400526.patch.ff53ebdc4859@nixpkgs.nixlore.dev>
References: <400526@nixpkgs.nixlore.dev> <400526.patch.ff53ebdc4859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400526#discussion_r2052400604
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/exatorrent/package.nix b/pkgs/by-name/ex/exatorrent/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +buildGoModule rec {
> +  pname = "exatorrent";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "varbhat";
> +    repo = "exatorrent";
> +    rev = "v${version}";

nit

```suggestion
    tag = "v${version}";
```
