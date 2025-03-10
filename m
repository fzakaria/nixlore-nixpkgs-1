From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Mon, 10 Mar 2025 16:35:28 +0000
Message-ID: <369283.rc1987652174@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1987599991@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1987599991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1987652174
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,54 @@
> [...]
> +        runHook postInstall
> +      '';
> +
> +    passthru = {
> +      inherit typstDeps;
> +    };
> +  }
> +)

I really like this change and encourage its adoption.
