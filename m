From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: uncurse arguments
Date: Sat, 16 Mar 2024 17:05:47 +0000
Message-ID: <296448.rc1527202217@nixpkgs.nixlore.dev>
In-Reply-To: <296448.patch.424d609df48f@nixpkgs.nixlore.dev>
References: <296448@nixpkgs.nixlore.dev> <296448.patch.424d609df48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296448#discussion_r1527202217
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -12,8 +12,10 @@
>  , rustc
>  , rustPlatform
>  , rust-bindgen
> +, nixosTests
> +}:
>  
> -, # The kernel source tarball.
> +{ # The kernel source tarball.

It'd be great if these function args could be annotated to make it clear what they represent; one for deps and one for options.

It's clear to me now but it took a bit to understand.
