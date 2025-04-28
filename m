From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: init at 1.22.1
Date: Mon, 28 Apr 2025 15:11:46 +0000
Message-ID: <402203.rc2063885434@nixpkgs.nixlore.dev>
In-Reply-To: <402203.rc2063055856@nixpkgs.nixlore.dev>
References: <402203@nixpkgs.nixlore.dev> <402203.rc2063055856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402203#discussion_r2063885434
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shogihome/package.nix b/pkgs/by-name/sh/shogihome/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-vVKdaFKOx4xm4BK+AjVr4cEDOHpOjOe58k2wUAhB9XA=";
> +  };
> +
> +  npmDepsHash = "sha256-OS5DR+24F98ICgQ6zL4VD231Rd5JB/gJKl+qNfnP3PE=";
> +
> +  patches = [
> +    ./electron-builder-config.patch

Thanks for the suggestion!

Upstream merged the patch https://github.com/sunfish-shogi/shogihome/pull/1184, and applied it in https://github.com/NixOS/nixpkgs/pull/402203/commits/3d79a4a1e26e7db720cb958825f7aad3a9e99b93
