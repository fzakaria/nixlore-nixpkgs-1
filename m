From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sun, 01 Mar 2026 11:24:29 +0000
Message-ID: <384728.rc2868852774@nixpkgs.nixlore.dev>
In-Reply-To: <384728.rc2866526448@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.rc2866526448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2868852774
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xash3d-fwgs/package.nix b/pkgs/by-name/xa/xash3d-fwgs/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  libvorbis,
> +  bzip2,
> +  hlsdk-portable,
> +  makeWrapper,
> +
> +  # Options
> +  buildSdk ? false,
> +  buildServer ? false,

We can't really do much about it because SDK is non-free. This package requires manual intervention anyway to get the game data so it's not like we lose much by not including it by default.
