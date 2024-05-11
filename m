From: "vimpostor" <vimpostor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Sat, 11 May 2024 09:02:54 +0000
Message-ID: <307792.rc1597405435@nixpkgs.nixlore.dev>
In-Reply-To: <307792.rc1597014793@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.rc1597014793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1597405435
X-GitHub-Login: vimpostor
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

Please use the upstream fix for that crash instead of your workaround: https://github.com/letoram/xarcan/commit/ecc4d0a6408dfeb19934e3bfd4c382b0862c03b4
For reference: https://github.com/letoram/xarcan/pull/12#issuecomment-2105260093
