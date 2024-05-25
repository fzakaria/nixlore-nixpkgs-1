From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libideviceactivation: init at 1.1.1
Date: Sat, 25 May 2024 18:51:18 +0000
Message-ID: <314590.rc1614808767@nixpkgs.nixlore.dev>
In-Reply-To: <314590.rc1614793466@nixpkgs.nixlore.dev>
References: <314590@nixpkgs.nixlore.dev> <314590.rc1614793466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314590#discussion_r1614808767
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libideviceactivation/package.nix b/pkgs/by-name/li/libideviceactivation/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    rev = "refs/tags/${finalAttrs.version}";
> +    hash = "sha256-owcQpCN4+A785oy9pCboJIyfpgZ6X+8PRzqGtWpYl2w=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    automake
> +    autoconf

Thanks! This is really cool. I was always getting things stored in `$out/usr/local/bin | lib | share` but this takes care of everything.

PTAL!
