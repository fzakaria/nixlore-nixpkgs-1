From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: modernize
Date: Sun, 09 Feb 2025 20:09:28 +0000
Message-ID: <380357.rc1948229474@nixpkgs.nixlore.dev>
In-Reply-To: <380357.patch.d15cb14276e1@nixpkgs.nixlore.dev>
References: <380357@nixpkgs.nixlore.dev> <380357.patch.d15cb14276e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380357#discussion_r1948229474
X-GitHub-Login: drupol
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

Perhaps `gitMinimal` would be enough here?
