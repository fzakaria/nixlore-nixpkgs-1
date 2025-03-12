From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp-conventional-commits: init at 2025-02-18
Date: Wed, 12 Mar 2025 22:03:23 +0000
Message-ID: <389302.rc1992359770@nixpkgs.nixlore.dev>
In-Reply-To: <389302.patch.ac4d5df015a5@nixpkgs.nixlore.dev>
References: <389302@nixpkgs.nixlore.dev> <389302.patch.ac4d5df015a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389302#discussion_r1992359770
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1423,6 +1423,19 @@ final: prev:
> [...]
> +  blink-cmp-conventional-commits = buildVimPlugin {
> +    pname = "blink-cmp-conventional-commits";
> +    version = "2025-02-18";
> +    src = fetchFromGitHub {
> +      owner = "disrupted";
> +      repo = "blink-cmp-conventional-commits";
> +      rev = "e7ce3ddcc6d4044067d6d77ab41d480202e814ad";
> +      sha256 = "0m72nyg3pm1ig04hvch6lzd4hy77dnmdxxmbq154qwkjhbm0bs6m";

```suggestion
      hash = "0m72nyg3pm1ig04hvch6lzd4hy77dnmdxxmbq154qwkjhbm0bs6m";
```
