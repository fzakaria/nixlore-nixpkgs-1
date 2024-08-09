From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 09 Aug 2024 13:17:18 +0000
Message-ID: <328980.rc1711448944@nixpkgs.nixlore.dev>
In-Reply-To: <328980.rc1694403401@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.rc1694403401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1711448944
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/r.section.md b/doc/languages-frameworks/r.section.md
> @@ -94,6 +94,43 @@ Executing `nix-shell` will then drop you into an environment equivalent to the
> [...]
>  re-enter the shell.
>  
> +## torch with GPU acceleration {#torch-gpu-accel}
> +
> +The `torch` package included in `nixpkgs` is based on the binary packages by the
> +mlverse team. By default, the CPU version of the package is installed. To enable
> +GPU acceleration, set `config.cudaSupport` to true when importing `nixpkgs` in a
> +`shell.nix`. You will also need to use `nixglhost`. Here is an example of such a

I have amended the docs to explain this is only for non-NixOS linux and that we are looking for people to fix torch for NixOS and darwin.
