From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mani: refactor and add self as maintainer
Date: Wed, 19 Mar 2025 14:57:45 +0000
Message-ID: <391266.rc2003557738@nixpkgs.nixlore.dev>
In-Reply-To: <391266.rc2003352249@nixpkgs.nixlore.dev>
References: <391266@nixpkgs.nixlore.dev> <391266.rc2003352249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391266#discussion_r2003557738
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mani/package.nix b/pkgs/by-name/ma/mani/package.nix
> @@ -1,9 +1,9 @@
> [...]
> +  git,
>    buildGoModule,
>    fetchFromGitHub,
> -  lib,
>    installShellFiles,
> -  git,
>    makeWrapper,
>  }:

done, thanks
