From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otree: init at 0.2.0
Date: Mon, 03 Jun 2024 19:04:54 +0000
Message-ID: <316252.rc1624919636@nixpkgs.nixlore.dev>
In-Reply-To: <316252.rc1624906017@nixpkgs.nixlore.dev>
References: <316252@nixpkgs.nixlore.dev> <316252.rc1624906017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316252#discussion_r1624919636
X-GitHub-Login: 0x61nas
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

fine, i'll squash all commits in one commit tho, do you wanna add your self as a maintainer?
