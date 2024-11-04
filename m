From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbconvert: init at 1.0.4
Date: Mon, 04 Nov 2024 13:24:47 +0000
Message-ID: <350741.rc1827727648@nixpkgs.nixlore.dev>
In-Reply-To: <350741.rc1827529984@nixpkgs.nixlore.dev>
References: <350741@nixpkgs.nixlore.dev> <350741.rc1827529984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350741#discussion_r1827727648
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbconvert/gui.nix b/pkgs/by-name/cb/cbconvert/gui.nix
> @@ -0,0 +1,54 @@
> [...]
> +      wrapGAppsHook3
> +    ];
> +  buildInputs =
> +    cbconvert.buildInputs
> +    ++ lib.optionals (stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isDarwin) [ gtk3 ];
> +
> +  vendorHash = "sha256-vvCvKecPszhNCQdgm3mQMb5+486BGZ9sz3R0b70eLeQ=";
> +  modRoot = "cmd/${pname}";

Done.
