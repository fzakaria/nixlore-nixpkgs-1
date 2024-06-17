From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Mon, 17 Jun 2024 16:01:46 +0000
Message-ID: <320475.rc1643050081@nixpkgs.nixlore.dev>
In-Reply-To: <320475.rc1642448511@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.rc1642448511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1643050081
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    description = "Linux drm driver, ported to FreeBSD";
> +    platforms = lib.platforms.freebsd;
> +    license = with licenses; [
> +      bsd2
> +      gpl2Only
> +    ];
> +  };
> +}

I switched to that exact rev and it seems CI is happy now.
