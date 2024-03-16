From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: uncurse arguments
Date: Sat, 16 Mar 2024 15:24:12 +0000
Message-ID: <296448.rc1527188641@nixpkgs.nixlore.dev>
In-Reply-To: <296448.rc1527188467@nixpkgs.nixlore.dev>
References: <296448@nixpkgs.nixlore.dev> <296448.rc1527188467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296448#discussion_r1527188641
X-GitHub-Login: K900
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

Sure.
