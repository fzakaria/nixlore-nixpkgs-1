From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Fri, 15 Nov 2024 11:05:12 +0000
Message-ID: <354836.rc1843600964@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.3d73d00cc9a8@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.3d73d00cc9a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1843600964
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codespell/package.nix b/pkgs/by-name/co/codespell/package.nix
> @@ -1,10 +1,10 @@
> [...]
>  , fetchFromGitHub
>  , aspellDicts
> -, python3
> +, python3Packages
>  }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {

Is that required for this change? Archivebox itself uses .pkgs https://github.com/NixOS/nixpkgs/pull/354836/files#diff-29cf5f290eff451b0a09749b0bacb0d55694bcb1912561aeeb9e9ea178e05636R57
