From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papers: 45.0-unstable-2024-03-27 -> 46.2
Date: Sat, 22 Jun 2024 17:05:41 +0000
Message-ID: <320100.c2184111204@nixpkgs.nixlore.dev>
In-Reply-To: <320100@nixpkgs.nixlore.dev>
References: <320100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320100#issuecomment-2184111204
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>   /private/tmp/nix-build-papers-46.1.drv-0/t9307-0/gettext/libtextstyle/lib/obstack.c:351:31: error: incompatible function pointer types initializing 'void (*)(void) __attribute__((noreturn))' with an expression of type 'void (void)' [-Wincompatible-function-pointer-types]
>   __attribute_noreturn__ void (*obstack_alloc_failed_handler) (void)
>                                 ^
> ```
> 
> On darwin (but actually Clang)
> 
> Try this:
> 
> https://github.com/NixOS/nixpkgs/blob/d603719ec6e294f034936c0d0dc06f689d91b6c3/pkgs/by-name/pa/paper-plane/package.nix#L111-L118

Added this, but I don't have a darwin box that I can test this on.
