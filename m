From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Wed, 27 Mar 2024 17:45:09 +0000
Message-ID: <298048.rc1541573673@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1539841844@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1539841844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1541573673
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  inherit version;
> +  pname = "limine";
> +  # We don't use the Git source but the release tarball, as the source has a
> +  # `./bootstrap` script performing non-standard network access to download
> +  # resources (a custom Git submodule-like replacement). Packaging this in Nix
> +  # is very cumbersome compared to using the release tarball, where the
> +  # `./bootstrap` step was already executed and we can `./configure` right
> +  # away.

Thanks! I changed the doc. Hope the new version is better
