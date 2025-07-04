From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yt-dlp: use fetchFromGitHub, use `nix-update-script`, generate manpages with pandoc
Date: Fri, 04 Jul 2025 10:30:58 +0000
Message-ID: <421372.rc2184995993@nixpkgs.nixlore.dev>
In-Reply-To: <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
References: <421372@nixpkgs.nixlore.dev> <421372.patch.182bc1e5f931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421372#discussion_r2184995993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
> @@ -52,6 +56,23 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    rm -f yt-dlp.1.temp.md
> +
> +    mkdir -p completions/bash completions/zsh completions/fish
> +    python devscripts/bash-completion.py
> +    python devscripts/zsh-completion.py completions/zsh/_yt-dlp
> +    python devscripts/fish-completion.py completions/fish/yt-dlp.fish
> +
> +    cp README.md README.txt

```suggestion
```
markdown is no txt
