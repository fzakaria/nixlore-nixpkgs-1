From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgnt: 2.14.3 -> 2.14.4-dev
Date: Tue, 26 Nov 2024 22:38:11 +0000
Message-ID: <355043.rc1859316172@nixpkgs.nixlore.dev>
In-Reply-To: <355043.rc1855510827@nixpkgs.nixlore.dev>
References: <355043@nixpkgs.nixlore.dev> <355043.rc1855510827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355043#discussion_r1859316172
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgnt/package.nix b/pkgs/by-name/li/libgnt/package.nix
> @@ -6,13 +6,13 @@
>  }:
>  stdenv.mkDerivation rec {
>    pname = "libgnt";
> -  version = "2.14.3";
> +  version = "2.14.4-dev";

AFAIU it's a permanent version. It's uploaded on sourceforge and tagged in the git repository: https://keep.imfreedom.org/libgnt/libgnt/shortlog
