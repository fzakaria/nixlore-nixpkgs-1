From: "Reputable2772" <Reputable2772@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gaiasky: init at 3.7.1
Date: Sat, 28 Mar 2026 09:39:04 +0000
Message-ID: <390356.rc3004619607@nixpkgs.nixlore.dev>
In-Reply-To: <390356.rc3001717978@nixpkgs.nixlore.dev>
References: <390356@nixpkgs.nixlore.dev> <390356.rc3001717978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390356#discussion_r3004619607
X-GitHub-Login: Reputable2772
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gaiasky/package.nix b/pkgs/by-name/ga/gaiasky/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +
> +  meta = {
> +    description = "Open source 3D universe visualization software for desktop and VR with support for more than a billion objects.";
> +    homepage = "https://gaiasky.space";
> +    changelog = "https://codeberg.org/gaiasky/gaiasky/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.mpl20;
> +    maintainers = with lib.maintainers; [ reputable2772 ];
> +    platforms = [ "x86_64-linux" ];

Fixed it, added both ARM & x86_64 Darwin.
