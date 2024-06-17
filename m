From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Mon, 17 Jun 2024 09:12:15 +0000
Message-ID: <320475.rc1642476728@nixpkgs.nixlore.dev>
In-Reply-To: <320475.rc1642448511@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.rc1642448511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1642476728
X-GitHub-Login: paparodeo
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

> I am using that. Which rev of nixpkgs is new enough?

not sure if this is the answer to your question but the nixfmt used by the workflow is
https://github.com/NixOS/nixpkgs/blob/a9b494b6bcc31b6df8459b307448103412270006/.github/workflows/check-nix-format.yml#L28-L30
```
NIX_PATH="nixpkgs=https://github.com/NixOS/nixpkgs/archive/4b455dc2048f73a79eb3713f342369ff58f93e0b.tar.gz" nix-env -f '<nixpkgs>' -iAP nixfmt-rfc-style
```
it is from months ago.
