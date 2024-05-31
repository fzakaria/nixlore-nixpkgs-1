From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.color-theme-solarized: convert to melpaBuild
Date: Fri, 31 May 2024 00:08:14 +0000
Message-ID: <279472.rc1621535642@nixpkgs.nixlore.dev>
In-Reply-To: <279472.patch.510bff940270@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev> <279472.patch.510bff940270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472#discussion_r1621535642
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
> @@ -1,26 +1,41 @@
> [...]
> -    repo = "emacs-color-theme-solarized";
> -    rev = "f3ca8902ea056fb8e46cb09f09c96294e31cd4ee";
> -    hash = "sha256-oxX0lo6sxotEiR3nPrKPE9H01HKB3ohB/p8eEHFTp5k=";
> -  };
> +    src = fetchFromGitHub {
> +      owner = "sellout";
> +      repo = "emacs-color-theme-solarized";
> +      rev = "b186e5d62d0b83cbf5cf38f7eb7a199dea9a3ee3";

Ideally, the bump and the `melpaBuild` conversion should be in two separate commits.
