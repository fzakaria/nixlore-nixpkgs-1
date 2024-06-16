From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dgl: init at 1.1.3
Date: Sun, 16 Jun 2024 20:33:18 +0000
Message-ID: <319786.rc1641974782@nixpkgs.nixlore.dev>
In-Reply-To: <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
References: <319786@nixpkgs.nixlore.dev> <319786.patch.dc015d675fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319786#discussion_r1641974782
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dgl/default.nix b/pkgs/development/python-modules/dgl/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +  version = "1.1.3";
> +  format = "other";
> +
> +  src = fetchFromGitHub {
> +    owner = "dmlc";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-FQxfyHPvqI1x4b3byCrTAf11El2MNOXtb5/jx66Yve4=";

```suggestion
    hash = "sha256-FQxfyHPvqI1x4b3byCrTAf11El2MNOXtb5/jx66Yve4=";
```
