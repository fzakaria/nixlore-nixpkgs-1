From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Mon, 17 Jun 2024 21:43:05 +0000
Message-ID: <320475.rc1643461410@nixpkgs.nixlore.dev>
In-Reply-To: <320475.patch.a46e74fd2323@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.patch.a46e74fd2323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1643461410
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/ping.nix b/pkgs/os-specific/bsd/freebsd/pkgs/ping.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildInputs = [
> +    libcasper
> +    libcapsicum
> +    libipsec
> +  ];
> +
> +  postPatch = ''
> +    sed -i 's/4555/0555/' $BSDSRCDIR/sbin/ping/Makefile

What's this?
