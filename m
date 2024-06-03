From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Mon, 03 Jun 2024 19:12:20 +0000
Message-ID: <316252.rc1624927465@nixpkgs.nixlore.dev>
In-Reply-To: <316252.rc1624906017@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev> <316252.rc1624906017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#discussion_r1624927465
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otree/package.nix b/pkgs/by-name/ot/otree/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-ukKlypGY0+xsci/loAnf0Sz5K+82gVzkb+KnZ139cIA=";
> +    leaveDotGit = true; # needed by build.rs
> +  };
> +
> +  nativeBuildInputs = [ git ];
> +
> +  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdks.frameworks.IOKit;

Thanks for the offer, @0x61nas, much appreciated, but I'll decline at this point. I might reconsider in the future…
