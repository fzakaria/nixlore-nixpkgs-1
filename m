From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: 3.15.5 -> 4.0.0
Date: Mon, 01 Jul 2024 13:34:04 +0000
Message-ID: <320502.rc1661067200@nixpkgs.nixlore.dev>
In-Reply-To: <320502.rc1661046181@nixpkgs.nixlore.dev>
References: <320502@nixpkgs.nixlore.dev> <320502.rc1661046181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320502#discussion_r1661067200
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -1,40 +1,54 @@
> [...]
>    ];
>  
>    doCheck = true;
>  
>    meta = {
> -    description = "St. Petersburg genome assembler, a toolkit for assembling and analyzing sequencing data";
> +    description =
> +      "St. Petersburg genome assembler, a toolkit for assembling and analyzing sequencing data";

Great! I was wondering why it did not format well...
