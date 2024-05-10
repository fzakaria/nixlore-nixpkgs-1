From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Fri, 10 May 2024 17:27:45 +0000
Message-ID: <307792.rc1597025932@nixpkgs.nixlore.dev>
In-Reply-To: <307792.rc1583760913@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.rc1583760913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1597025932
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
> @@ -85,6 +85,10 @@ stdenv.mkDerivation (finalPackages: {
>      xtrans
>    ];
>  
> +  patches = [
> +    ./0001-fix-segfault.patch

Done
