From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Mon, 17 Jun 2024 08:53:52 +0000
Message-ID: <320475.rc1642448511@nixpkgs.nixlore.dev>
In-Reply-To: <320475.patch.e589fdb72dc1@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.patch.e589fdb72dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1642448511
X-GitHub-Login: JohnRTitor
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

CI errors suggests that `nixfmt` fails. Could you format with `nixfmt-rfc-style` instead?
