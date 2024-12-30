From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atf: 0.21-unstable-2021-09-01 -> 0.22
Date: Mon, 30 Dec 2024 04:45:24 +0000
Message-ID: <368294.rc1899270111@nixpkgs.nixlore.dev>
In-Reply-To: <368294.rc1899168917@nixpkgs.nixlore.dev>
References: <368294@nixpkgs.nixlore.dev> <368294.rc1899168917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368294#discussion_r1899270111
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atf/package.nix b/pkgs/by-name/at/atf/package.nix
> @@ -10,33 +10,23 @@
> [...]
> -    (fetchpatch {
> -      name = "fix-use-after-free.patch";
> -      url = "https://github.com/freebsd/atf/commit/fb22f3837bcfdce5ce8b3c0e18af131bb6902a02.patch";
> -      hash = "sha256-p4L3sxSYfMSzwKrUDlEZpoJydbaK3Hcbvn90KlPHkic=";
> -    })
> +    # https://github.com/freebsd/atf/issues/88
> +    # https://github.com/freebsd/atf/pull/85
> +    ./pr-85.patch

I just follow what maintainers said on issue 88.
