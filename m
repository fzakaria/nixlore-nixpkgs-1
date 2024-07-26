From: "danbulant" <danbulant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-block-notify: init at 0.7.11
Date: Fri, 26 Jul 2024 07:42:49 +0000
Message-ID: <327891.rc1692646307@nixpkgs.nixlore.dev>
In-Reply-To: <327891.rc1692631863@nixpkgs.nixlore.dev>
References: <327891@nixpkgs.nixlore.dev> <327891.rc1692631863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327891#discussion_r1692646307
X-GitHub-Login: danbulant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-block-notify/package.nix b/pkgs/by-name/ud/udev-block-notify/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    owner = "eworm-de";
> +    repo = "udev-block-notify";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-A0uhfb2mEAAJgxRkv+MWTk/9oFiz3r7deAlu1Kpk+CI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    multimarkdown

Makefile uses this during build to generate the HTML documentation.
I could disable that if that's not desired.
