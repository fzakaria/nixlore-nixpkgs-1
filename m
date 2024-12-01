From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sptlrx: 1.1.0 -> 1.2.2
Date: Sun, 01 Dec 2024 03:22:53 +0000
Message-ID: <360405.rc1864718123@nixpkgs.nixlore.dev>
In-Reply-To: <360405.patch.09b9a5dbabca@nixpkgs.nixlore.dev>
References: <360405@nixpkgs.nixlore.dev> <360405.patch.09b9a5dbabca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360405#discussion_r1864718123
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sptlrx/package.nix b/pkgs/by-name/sp/sptlrx/package.nix
> @@ -2,19 +2,20 @@
> [...]
>      rev = "v${version}";
> -    hash = "sha256-6GbefTWrhH6RdASmSrugd4xESkwqFVF5qwFmf0JUDTY=";
> +    hash = "sha256-b8ALhEjolH0RH+I9HVQeOagPBi2isLNUxqKdj5u2O9s=";
>    };
>  
> -  vendorHash = "sha256-Ll5jUjpx4165BAE86/z95i4xa8fdKlfxqrUc/gDLqJ0=";
> -
> +  vendorHash = "sha256-pExSQcYjqliZZg/91t52yk6UJ4QCbpToMpONIFUNkwc=";

Total nitpick: we usually keep this spacing
