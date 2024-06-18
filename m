From: "lpchaim" <lpchaim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartcat: init at 1.3.0
Date: Tue, 18 Jun 2024 22:02:05 +0000
Message-ID: <320821.rc1645147547@nixpkgs.nixlore.dev>
In-Reply-To: <320821.rc1644770482@nixpkgs.nixlore.dev>
References: <320821@nixpkgs.nixlore.dev> <320821.rc1644770482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320821#discussion_r1645147547
X-GitHub-Login: lpchaim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartcat/package.nix b/pkgs/by-name/sm/smartcat/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    openssl.dev
> +    xorg.libX11.dev
> +  ];
> +
> +  PKG_CONFIG_PATH = lib.makeSearchPath "lib/pkgconfig" buildInputs;
> +
> +  meta = with lib; {
> +    description = "A cat-like command to integrate large language models into the command line";

Right, fair enough. I was trying to somewhat capture the original description's vibes but I think I overcompensated so that's for the best.
