From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: uncurse arguments
Date: Sat, 16 Mar 2024 15:22:53 +0000
Message-ID: <296448.rc1527188467@nixpkgs.nixlore.dev>
In-Reply-To: <296448.patch.424d609df48f@nixpkgs.nixlore.dev>
References: <296448@nixpkgs.nixlore.dev> <296448.patch.424d609df48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296448#discussion_r1527188467
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -12,8 +12,9 @@
>  , rustc
>  , rustPlatform
>  , rust-bindgen
> -
> -, # The kernel source tarball.
> +, nixosTests
> +}:
> +{ # The kernel source tarball.

Nit: a whitespace makes it clearer.

```suggestion
}:

{ # The kernel source tarball.
```
