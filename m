From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos-option: cleanup and linting
Date: Mon, 18 Nov 2024 16:23:58 +0000
Message-ID: <355748.rc1846894808@nixpkgs.nixlore.dev>
In-Reply-To: <355748.rc1842552200@nixpkgs.nixlore.dev>
References: <355748@nixpkgs.nixlore.dev> <355748.rc1842552200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355748#discussion_r1846894808
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-option/.clang-tidy b/pkgs/tools/nix/nixos-option/.clang-tidy
> @@ -0,0 +1,22 @@
> +Checks:
> +- bugprone-*
> +# don't find them too problematic
> +- -bugprone-easily-swappable-parameters
> +- performance-*
> +- modernize-*

removed.
