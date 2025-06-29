From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaktc: init at 0.23.5
Date: Sun, 29 Jun 2025 10:24:46 +0000
Message-ID: <420832.rc2173706079@nixpkgs.nixlore.dev>
In-Reply-To: <420832.rc2173697065@nixpkgs.nixlore.dev>
References: <420832@nixpkgs.nixlore.dev> <420832.rc2173697065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420832#discussion_r2173706079
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaktc/package.nix b/pkgs/by-name/mf/mfaktc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    cudatoolkit
> +    cudaPackages.cuda_cudart
> +    autoAddDriverRunpath
> +  ];
> +
> +  preBuild = ''
> +    cd src
> +  '';

When using your suggestion, I still get the same error
`/nix/store/z3za8hfc24wb117s50p8b10agjkgm039-binutils-2.44/bin/ld: cannot open output file ../mfaktc: Permission denied`
