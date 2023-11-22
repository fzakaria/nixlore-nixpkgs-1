From: "starzation" <starzation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: unstable-2023-04-23 -> unstable-2023-10-22; harec: unstable-2023-04-23 -> unstable-2023-10-23
Date: Wed, 22 Nov 2023 11:01:51 +0000
Message-ID: <266456.rc1401876296@nixpkgs.nixlore.dev>
In-Reply-To: <266456.rc1401870863@nixpkgs.nixlore.dev>
References: <266456@nixpkgs.nixlore.dev> <266456.rc1401870863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266456#discussion_r1401876296
X-GitHub-Login: starzation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/harec/default.nix b/pkgs/development/compilers/hare/harec/default.nix
> @@ -2,34 +2,51 @@
> [...]
> +  passthru = {
> +    # We create this attribute so that the `hare` package can access the
> +    # overwritten `qbe`.
> +    qbeUnstable = qbe';
> +  };
> +
>    meta = {
>      homepage = "http://harelang.org/";

I forgot there are another in `hare` should change that too
