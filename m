From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: modernize
Date: Sun, 09 Feb 2025 21:12:14 +0000
Message-ID: <380357.rc1948241000@nixpkgs.nixlore.dev>
In-Reply-To: <380357.rc1948229474@nixpkgs.nixlore.dev>
References: <380357@nixpkgs.nixlore.dev> <380357.rc1948229474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380357#discussion_r1948241000
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-prefetch/package.nix b/pkgs/by-name/ni/nix-prefetch/package.nix
> @@ -3,31 +3,38 @@
> [...]
>    libxml2,
>    libxslt,
> +  makeWrapper,
> +
> +  # wrapper
>    coreutils,
>    gawk,
> +  git,

Done
