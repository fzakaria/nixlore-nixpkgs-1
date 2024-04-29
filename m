From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akkoma: 3.12.2 -> 3.13.1
Date: Mon, 29 Apr 2024 09:44:31 +0000
Message-ID: <307324.rc1582789978@nixpkgs.nixlore.dev>
In-Reply-To: <307324.r2027993553@nixpkgs.nixlore.dev>
References: <307324@nixpkgs.nixlore.dev> <307324.r2027993553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307324#discussion_r1582789978
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/admin-fe/default.nix b/pkgs/servers/akkoma/admin-fe/default.nix
> @@ -2,26 +2,25 @@
> [...]
> +, git
>  , python3, pkg-config, libsass
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "admin-fe";
> -  version = "unstable-2024-02-25";
> +  version = "stable-2024-04-27";

The package naming guidelines recommend using an `unstable` prefix for packages not based on an explicit upstream release: <https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming>
