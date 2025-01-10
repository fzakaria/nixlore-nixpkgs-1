From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdfresize: fix configure
Date: Fri, 10 Jan 2025 21:39:51 +0000
Message-ID: <368874.rc1911458498@nixpkgs.nixlore.dev>
In-Reply-To: <368874.rc1905676577@nixpkgs.nixlore.dev>
References: <368874@nixpkgs.nixlore.dev> <368874.rc1905676577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368874#discussion_r1911458498
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bd/bdfresize/package.nix b/pkgs/by-name/bd/bdfresize/package.nix
> @@ -13,7 +13,10 @@ stdenv.mkDerivation rec {
>      hash = "sha256-RAz8BiCgI35GNSwUoHdMqj8wWXWbCiDe/vyU6EkIl6Y=";
>    };
>  
> -  patches = [ ./remove-malloc-declaration.patch ];
> +  patches = [
> +    ./fix-configure.patch

I think a patch is the more elegant solution here.
