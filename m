From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_man-pages:_6.9.1_=E2=86=92_6.11;_clean_up_&_pro?= =?utf-8?q?vide_update_script?=
Date: Sat, 15 Feb 2025 21:53:23 +0000
Message-ID: <382390.rc1957197424@nixpkgs.nixlore.dev>
In-Reply-To: <382390.patch.0bf298395140@nixpkgs.nixlore.dev>
References: <382390@nixpkgs.nixlore.dev> <382390.patch.0bf298395140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382390#discussion_r1957197424
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
> @@ -2,40 +2,55 @@
> [...]
>    pname = "man-pages";
> -  version = "6.9.1";
> +  version = "6.11";
>  
>    src = fetchurl {
> -    url = "mirror://kernel/linux/docs/man-pages/${pname}-${version}.tar.xz";
> -    hash = "sha256-4jy6wp8RC6Vx8NqFI+edNzaRRm7X8qMTAXIYF9NFML0=";
> +    url = "mirror://kernel/linux/docs/man-pages/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";

Let's not use `pname` here.
