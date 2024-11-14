From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mptcpd: init at 0.13
Date: Thu, 14 Nov 2024 16:00:49 +0000
Message-ID: <355928.rc1842479252@nixpkgs.nixlore.dev>
In-Reply-To: <355928.patch.d3aff108c8c3@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev> <355928.patch.d3aff108c8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928#discussion_r1842479252
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mptcpd/package.nix b/pkgs/by-name/mp/mptcpd/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    autoreconfHook
> +    autoconf-archive
> +    doxygen
> +    graphviz
> +    pandoc
> +    perl
> +    pkg-config
> +  ];

Would move nativeBuildInputs before configure steps, since they are available this early.
