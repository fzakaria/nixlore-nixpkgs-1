From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Tue, 29 Apr 2025 11:33:11 +0000
Message-ID: <400351.rc2066125671@nixpkgs.nixlore.dev>
In-Reply-To: <400351.r2803073014@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.r2803073014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2066125671
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -346,6 +346,8 @@
>    There is also a breaking change in the handling of CUDA. Instead of using a CUDA compatible jaxlib
>    as before, you can use plugins like `python3Packages.jax-cuda12-plugin`.
>  
> +- Added `allowVariants` to gate availability of package sets like `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc.

I'm not sure, yet, why we need a new config option for that - and why those can't be behind `allowAliases` directly?
