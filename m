From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gasket: 1.0-18 -> 1.0-18-unstable-2023-09-05
Date: Tue, 12 Dec 2023 02:23:00 +0000
Message-ID: <273686.rc1423329230@nixpkgs.nixlore.dev>
In-Reply-To: <273686.patch.528365383f85@nixpkgs.nixlore.dev>
References: <273686@nixpkgs.nixlore.dev> <273686.patch.528365383f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273686#discussion_r1423329230
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gasket/default.nix b/pkgs/os-specific/linux/gasket/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "gasket";
> -  version = "1.0-18";
> +  version = "1.0-18-09385d4";

According to https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming, this should be `1.0-18-unstable-2023-09-05`.

I think.
