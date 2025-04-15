From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imager: init at 4.4-01
Date: Tue, 15 Apr 2025 12:10:23 +0000
Message-ID: <367248.rc2044378864@nixpkgs.nixlore.dev>
In-Reply-To: <367248.rc1963909651@nixpkgs.nixlore.dev>
References: <367248@nixpkgs.nixlore.dev> <367248.rc1963909651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367248#discussion_r2044378864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imager/package.nix b/pkgs/by-name/im/imager/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    ncurses
> +  ];
> +
> +  patches =
> +    [
> +      ./python-ldflags.patch
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin ([

> Why updates from linux machines would break the patches? 

because no one would notice if they still apply and work. That wouldn't be tested.
