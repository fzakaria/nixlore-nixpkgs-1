From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 15:36:25 +0000
Message-ID: <400157.rc2052619638@nixpkgs.nixlore.dev>
In-Reply-To: <400157.rc2052111309@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.rc2052111309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052619638
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dleyna-renderer/package.nix b/pkgs/by-name/dl/dleyna-renderer/package.nix
> @@ -1,76 +0,0 @@
> [...]
> -    gssdp
> -    gupnp
> -    gupnp-av
> -    gupnp-dlna
> -    libsoup_2_4
> -  ];
> -
> -  preFixup = ''

The renderer, server and core are now all in the same package. If you build the combined package, it is almost exactly the same as all three previous packages overlayed with each other
