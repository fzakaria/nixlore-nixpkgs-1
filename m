From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: use DWARF exception handling for i686-w64-mingw32
Date: Mon, 07 Sep 2026 17:39:46 +0000
Message-ID: <367564.rc3951762720@nixpkgs.nixlore.dev>
In-Reply-To: <367564.rc3945466929@nixpkgs.nixlore.dev>
References: <367564@nixpkgs.nixlore.dev> <367564.rc3945466929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367564#discussion_r3951762720
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -40,15 +40,6 @@
>  
>  assert !enablePlugin -> disableGdbPlugin;
>  
> -# Note [Windows Exception Handling]

It was nonsensical, you can either have SJLJ **or** DWARF2 EH. If we want some comment in source then copying my earlier comment (https://github.com/NixOS/nixpkgs/pull/367564#issuecomment-2816790340) there would work.
