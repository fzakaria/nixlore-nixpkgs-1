From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: force build with go 1.20
Date: Tue, 07 Nov 2023 15:32:33 +0000
Message-ID: <265445.rc1385113863@nixpkgs.nixlore.dev>
In-Reply-To: <265445.rc1382473477@nixpkgs.nixlore.dev>
References: <265445@nixpkgs.nixlore.dev> <265445.rc1382473477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265445#discussion_r1385113863
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gomplate/default.nix b/pkgs/development/tools/gomplate/default.nix
> @@ -1,9 +1,16 @@
> +# Gomplate 3.x does not build with go > 1.20.
> +# Version 4 of gomplate (yet unreleased) should not have this issue.
> +#
> +# see https://github.com/hairyhenderson/gomplate/issues/1872
> +
>  { lib
> -, buildGoModule
> +#, buildGoModule

I still don't follow: it's not "everyone" it's just one person - and not some random guy, I am the sole maintainer of this package.

Anyway, for future changes I'll try and keep a separate set of separate, private notes in order not to upset people. Thanks for merging this.
