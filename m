From: "danbulant" <danbulant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-block-notify: init at 0.7.11
Date: Fri, 26 Jul 2024 07:44:50 +0000
Message-ID: <327891.rc1692648583@nixpkgs.nixlore.dev>
In-Reply-To: <327891.rc1692623901@nixpkgs.nixlore.dev>
References: <327891@nixpkgs.nixlore.dev> <327891.rc1692623901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327891#discussion_r1692648583
X-GitHub-Login: danbulant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-block-notify/package.nix b/pkgs/by-name/ud/udev-block-notify/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    repo = "udev-block-notify";
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-A0uhfb2mEAAJgxRkv+MWTk/9oFiz3r7deAlu1Kpk+CI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    multimarkdown
> +    coreutils

I wasn't sure if install was always available without it, thanks
