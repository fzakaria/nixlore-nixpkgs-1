From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 24 Jan 2025 07:55:20 +0000
Message-ID: <369283.rc1928279774@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1912529640@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1912529640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1928279774
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/typst-packages/cetz.nix b/pkgs/development/typst-packages/cetz.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  typstDeps = [ typstPackages.oxifmt ];
> +
> +  prePatch = ''
> +    patchShebangs --build scripts/package
> +  '';
> +
> +  buildPhase = ''

I am pulling the packages directly from the typst universe. So this is no longer the case
