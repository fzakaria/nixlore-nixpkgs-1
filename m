From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] trealla: 2.34.0 -> 2.51.7
Date: Thu, 02 May 2024 03:30:33 +0000
Message-ID: <308416.rc1587021695@nixpkgs.nixlore.dev>
In-Reply-To: <308416.r2034752033@nixpkgs.nixlore.dev>
References: <308416@nixpkgs.nixlore.dev> <308416.r2034752033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308416#discussion_r1587021695
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trealla/package.nix b/pkgs/by-name/tr/trealla/package.nix
> @@ -1,38 +1,33 @@
> [...]
> +  libffi,
> +  openssl,
> +  readline,
> +  stdenv,
> +  valgrind,
> +  xxd,
> +  # Boolean flags
> +  checkLeaks ? false,

a comment about why you might not want to enable this test would be good. i'm assuming it's pretty taxing?
