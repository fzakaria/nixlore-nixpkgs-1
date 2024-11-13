From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hydra-menu: init at 0-unstable-2024-06-18
Date: Wed, 13 Nov 2024 11:56:27 +0000
Message-ID: <320916.rc1840127461@nixpkgs.nixlore.dev>
In-Reply-To: <320916.patch.27a8d1d5299f@nixpkgs.nixlore.dev>
References: <320916@nixpkgs.nixlore.dev> <320916.patch.27a8d1d5299f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320916#discussion_r1840127461
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hydra-menu/package.nix b/pkgs/by-name/hy/hydra-menu/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  name = "hydra-menu";
> +  version = "0-unstable-2024-06-18";
> +
> +  src = fetchFromGitHub {
> +    owner = "emad-elsaid";
> +    repo = "hydra";
> +    rev = "92d59e3a440eb9ebe098551ba972c894b1601f7f";
> +    sha256 = "dSwxIiFqfNp5OhTWl1OCc1XYgMG3pqYfXtQM7thvGOQ=";

```suggestion
    hash = "sha256-dSwxIiFqfNp5OhTWl1OCc1XYgMG3pqYfXtQM7thvGOQ=";
```
