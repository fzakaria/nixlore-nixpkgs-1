From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Thu, 26 Feb 2026 18:18:37 +0000
Message-ID: <384728.rc2860610269@nixpkgs.nixlore.dev>
In-Reply-To: <384728.rc2836359078@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.rc2836359078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2860610269
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash-dedicated/package.nix b/pkgs/by-name/xa/xash-dedicated/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  dontAddPrefix = true;
> +
> +  wafConfigureFlags = [
> +    "-T release"
> +    "-d"

`xonotic` has an option to build as a dedicated server though it still uses `default.nix`. `wesnoth` has optional devel version that is still in the `by-name` hierarchy with `package.nix`.
