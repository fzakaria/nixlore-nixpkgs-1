From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Wed, 19 Jun 2024 05:56:49 +0000
Message-ID: <320475.rc1645446665@nixpkgs.nixlore.dev>
In-Reply-To: <320475.rc1643458685@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.rc1643458685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1645446665
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix b/pkgs/os-specific/bsd/freebsd/pkgs/rc.nix
> @@ -0,0 +1,87 @@
> [...]
> +    mount
> +    protect
> +  ];
> +in
> +mkDerivation rec {
> +  path = "libexec/rc";
> +
> +  # no idea why but the normal derivation setup refuses to produce output even with the CONF* vars set.

I took another dive and figured it out. All better!
