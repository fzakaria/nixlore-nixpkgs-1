From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Mon, 06 Jan 2025 22:43:44 +0000
Message-ID: <371449.rc1904712075@nixpkgs.nixlore.dev>
In-Reply-To: <371449.patch.62c7468dbf17@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.patch.62c7468dbf17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1904712075
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biosppy/default.nix b/pkgs/development/python-modules/biosppy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    sphinxHook
> +    sphinx-rtd-theme
> +    pillow
> +    commonmark
> +    recommonmark
> +  ];
> +
> +  pythonRelaxDeps = true;

If there's only a few deps that need to be relaxed, better to list them.
