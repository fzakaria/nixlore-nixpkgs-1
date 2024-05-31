From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.color-theme-solarized: convert to melpaBuild
Date: Fri, 31 May 2024 00:09:36 +0000
Message-ID: <279472.rc1621536233@nixpkgs.nixlore.dev>
In-Reply-To: <279472.patch.510bff940270@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev> <279472.patch.510bff940270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472#discussion_r1621536233
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
> @@ -1,26 +1,41 @@
> [...]
> +      repo = "emacs-color-theme-solarized";
> +      rev = "b186e5d62d0b83cbf5cf38f7eb7a199dea9a3ee3";
> +      hash = "sha256-7E8r56dzfD06tsQEnqU5mWSbwz9x9QPbzken2J/fhlg=";
> +    };
> +
> +    packageRequires = [
> +      color-theme
> +    ];

Not needed since https://github.com/sellout/emacs-color-theme-solarized/commit/30dfe48d811fbbe7180bda3b98bf10e4037b6061.

```suggestion
```
