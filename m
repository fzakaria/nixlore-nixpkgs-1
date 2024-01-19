From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polylux2pdfpc: init at 0.3.1
Date: Fri, 19 Jan 2024 21:34:07 +0000
Message-ID: <280525.rc1459813213@nixpkgs.nixlore.dev>
In-Reply-To: <280525.patch.75731aa67f67@nixpkgs.nixlore.dev>
References: <280525@nixpkgs.nixlore.dev> <280525.patch.75731aa67f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280525#discussion_r1459813213
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polylux2pdfpc/package.nix b/pkgs/by-name/po/polylux2pdfpc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = (fetchFromGitHub {
> +    owner = "andreasKroepelin";
> +    repo = "polylux";
> +    rev = "v${version}";
> +    sparseCheckout = [ dirname ];
> +    hash = "sha256-GefX7XsUfOMCp2THstSizRGpKAoq7yquVukWQjGuFgc=";
> +  }) + "/${dirname}";

Aren't we supposed to use `sourceRoot` here ?
