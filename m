From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stown: new package contribution
Date: Sat, 22 Mar 2025 11:34:43 +0000
Message-ID: <389975.rc2008753122@nixpkgs.nixlore.dev>
In-Reply-To: <389975.rc2008741508@nixpkgs.nixlore.dev>
References: <389975@nixpkgs.nixlore.dev> <389975.rc2008741508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389975#discussion_r2008753122
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stown/package.nix b/pkgs/by-name/st/stown/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    python3Packages.setuptools
> +    python3Packages.wheel
> +  ];
> +
> +  nativeCheckInputs = [
> +    python3Packages.unittestCheckHook
> +    tree
> +  ];

I have read [the docs](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md) again, and since we have actual unit tests and you don't feel strongly about the subject, I think it is acceptable to rely on the default behaviour here.
