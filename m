From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efficient-compression-tool: 0.9.1 -> 0.9.5
Date: Wed, 04 Jun 2025 18:14:32 +0000
Message-ID: <412472.rc2127174367@nixpkgs.nixlore.dev>
In-Reply-To: <412472.rc2125579792@nixpkgs.nixlore.dev>
References: <412472@nixpkgs.nixlore.dev> <412472.rc2125579792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412472#discussion_r2127174367
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ef/efficient-compression-tool/package.nix b/pkgs/by-name/ef/efficient-compression-tool/package.nix
> @@ -6,27 +6,41 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-TSV5QXf6GuHAwQrde3Zo9MA1rtpAhtRg0UTzMkBnHB8=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-mlqRDYwgLiB/mRaXkkPTCLiDGxTXqEgu5Nz5jhr1Hsg=";
>      fetchSubmodules = true;
>    };
>  
> +  postPatch = ''

Done.
