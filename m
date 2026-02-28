From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xash3d-fwgs: init at 0-unstable-2026-02-25
Date: Sat, 28 Feb 2026 11:00:03 +0000
Message-ID: <384728.rc2867369819@nixpkgs.nixlore.dev>
In-Reply-To: <384728.rc2866526448@nixpkgs.nixlore.dev>
References: <384728@nixpkgs.nixlore.dev> <384728.rc2866526448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384728#discussion_r2867369819
X-GitHub-Login: r4v3n6101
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

I did that, but what about sdk? Seems like Valve doesn't supply the SDK for 64bit OSes, so it is mandatory to use it (the game doesn't work w/o `hlsdk-portable`)
