From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Wed, 30 Apr 2025 13:50:38 +0000
Message-ID: <400351.rc2068711349@nixpkgs.nixlore.dev>
In-Reply-To: <400351.rc2066125671@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.rc2066125671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2068711349
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
> @@ -346,6 +346,8 @@
>    There is also a breaking change in the handling of CUDA. Instead of using a CUDA compatible jaxlib
>    as before, you can use plugins like `python3Packages.jax-cuda12-plugin`.
>  
> +- Added `allowVariants` to gate availability of package sets like `pkgsLLVM`, `pkgsMusl`, `pkgsZig`, etc.

Yeah, the CI side of things will be later on so we have time to figure things out. We can at least disable it in GHA and Ofborg which would block a lot of PR's because of eval failures.
