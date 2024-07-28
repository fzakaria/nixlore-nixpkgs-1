From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmp: init at 1.1.1
Date: Sun, 28 Jul 2024 20:36:53 +0000
Message-ID: <329351.rc1694320264@nixpkgs.nixlore.dev>
In-Reply-To: <329351.patch.acfeff6d5439@nixpkgs.nixlore.dev>
References: <329351@nixpkgs.nixlore.dev> <329351.patch.acfeff6d5439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329351#discussion_r1694320264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmp/package.nix b/pkgs/by-name/cb/cbmp/package.nix
> @@ -0,0 +1,41 @@
> +{
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  lib,
> +  ...
> +}:

```suggestion
}:

```
