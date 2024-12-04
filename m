From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Wed, 04 Dec 2024 21:34:55 +0000
Message-ID: <317333.rc1870309247@nixpkgs.nixlore.dev>
In-Reply-To: <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev> <317333.patch.159c8401016a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#discussion_r1870309247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-node-client/package.nix b/pkgs/by-name/ne/neovim-node-client/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "node-client";
> +  version = "5.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "neovim";
> +    repo = "node-client";
> +    rev = "02a5fdef8e3ec2812d295981db38dbccf82e0728";

```suggestion
    rev = "refs/tags/v${version}";
```
