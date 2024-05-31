From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] artalk: add completion scripts
Date: Fri, 31 May 2024 11:17:32 +0000
Message-ID: <315892.rc1622273073@nixpkgs.nixlore.dev>
In-Reply-To: <315892.patch.3bba86ca6b25@nixpkgs.nixlore.dev>
References: <315892@nixpkgs.nixlore.dev> <315892.patch.3bba86ca6b25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315892#discussion_r1622273073
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
> @@ -1,18 +1,19 @@
> [...]
> +  artalk,
>    buildGoModule,
>    fetchFromGitHub,
> -  artalk,
> -  testers,
>    fetchurl,
> +  installShellFiles,
> +  lib,

There is no problem with putting lib first, no need to change it
