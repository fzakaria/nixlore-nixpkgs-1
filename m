From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Mon, 17 Jun 2024 21:39:29 +0000
Message-ID: <320475.rc1643458685@nixpkgs.nixlore.dev>
In-Reply-To: <320475.patch.95bed7c7888c@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.patch.95bed7c7888c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1643458685
X-GitHub-Login: Ericson2314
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

hmm?
