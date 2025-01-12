From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 12 Jan 2025 19:48:54 +0000
Message-ID: <369283.rc1912524320@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1905523517@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1905523517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1912524320
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,19 @@
> [...]
> +    name = "typst-package-${pname}-${version}";
> +
> +    installPhase =
> +      let
> +        outDir = "$out/${pname}/${version}";
> +      in
> +      ''
> +        runHook preInstall

Fixed
