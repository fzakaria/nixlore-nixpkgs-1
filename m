From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Thu, 24 Apr 2025 13:35:47 +0000
Message-ID: <400351.rc2058468511@nixpkgs.nixlore.dev>
In-Reply-To: <400351.rc2058199803@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.rc2058199803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2058468511
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -336,6 +336,9 @@
>    There is also a breaking change in the handling of CUDA. Instead of using a CUDA compatible jaxlib
>    as before, you can use plugins like `python3Packages.jax-cuda12-plugin`.
>  
> +- `allowAliases` being disabled now throws an error, added `allowVariants` to hold things like
> +  `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc.
> +

That's a slightly better explanation and together with the code I read I understand what you mean now. But this is not clear at all to a reader of the release notes alone, I think.
