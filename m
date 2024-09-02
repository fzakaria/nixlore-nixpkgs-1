From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix building for riscv32-linux
Date: Mon, 02 Sep 2024 11:11:41 +0000
Message-ID: <338977.rc1740737244@nixpkgs.nixlore.dev>
In-Reply-To: <338977.patch.b714424d9214@nixpkgs.nixlore.dev>
References: <338977@nixpkgs.nixlore.dev> <338977.patch.b714424d9214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338977#discussion_r1740737244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -87,6 +87,7 @@ let
>          x86_64-linux = "./Configure linux-x86_64";
>          x86_64-solaris = "./Configure solaris64-x86_64-gcc";
>          powerpc64-linux = "./Configure linux-ppc64";
> +        riscv32-linux = "./Configure linux-latomic";

Do you have a source for linux-latomic by chance? 😅
