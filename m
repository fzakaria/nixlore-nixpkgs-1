From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-node-client: init at 5.3.0
Date: Wed, 05 Jun 2024 15:02:58 +0000
Message-ID: <317333.rc1627958458@nixpkgs.nixlore.dev>
In-Reply-To: <317333.r2099489052@nixpkgs.nixlore.dev>
References: <317333@nixpkgs.nixlore.dev> <317333.r2099489052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317333#discussion_r1627958458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-node-host/package.nix b/pkgs/by-name/ne/neovim-node-host/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  lib,
> +  buildNpmPackage,
> +  fetchNpmDeps,
> +  fetchFromGitHub,
> +  ...

```suggestion
```
