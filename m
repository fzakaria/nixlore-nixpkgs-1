From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: fix missing atomic ops errors on risc-v
Date: Sun, 19 Nov 2023 04:42:00 +0000
Message-ID: <268067.rc1398321911@nixpkgs.nixlore.dev>
In-Reply-To: <268067.rc1397013329@nixpkgs.nixlore.dev>
References: <268067@nixpkgs.nixlore.dev> <268067.rc1397013329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268067#discussion_r1398321911
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -151,6 +151,15 @@ in
>  }.${majorVersion} or [])
>  
>  
> +### RISC-V
> +
> +
> +# https://gcc.gnu.org/git?p=gcc.git;a=commit;h=f797260adaf52bee0ec0e16190bbefbe1bfc3692

Then why not just use

- https://github.com/NixOS/nixpkgs/pull/268097
