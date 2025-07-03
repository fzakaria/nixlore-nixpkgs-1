From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: shorten for readability
Date: Thu, 03 Jul 2025 23:46:44 +0000
Message-ID: <421104.rc2183945342@nixpkgs.nixlore.dev>
In-Reply-To: <421104.rc2177295584@nixpkgs.nixlore.dev>
References: <421104@nixpkgs.nixlore.dev> <421104.rc2177295584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421104#discussion_r2183945342
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -50,99 +52,102 @@ This section describes in some detail how changes can be made and proposed with
> [...]
> -It is used to remove further hidden dependencies set by the build environment to improve reproducibility.
> +It is used to remove further hidden dependencies set by the build environment, to improve reproducibility.
>  This includes access to the network during the build outside of `fetch*` functions and files outside the Nix store.
> -Depending on the operating system, access to other resources is blocked as well (e.g., inter-process communication is isolated on Linux); see [sandbox](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox) in the Nix manual for details.
> +Depending on the operating system, access to other resources is blocked as well; see [sandbox](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox) in the Nix manual for details.
>  
> -In pull requests for [nixpkgs](https://github.com/NixOS/nixpkgs/) people are asked to test builds with sandboxing enabled (see `Tested using sandboxing` in the pull request template) because in [Hydra](https://nixos.org/hydra/) sandboxing is also used.
> +Please test builds with sandboxing enabled, because it is also used in [Hydra](https://nixos.org/hydra).

I often see builds fail on the nix-community darwin builder where the sandbox is enabled, that then go on to succeed on hydra. As such I assume at least local networking is relaxed on hydra?
