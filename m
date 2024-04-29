From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xarcan: bump and add update script
Date: Mon, 29 Apr 2024 20:59:45 +0000
Message-ID: <307792.rc1583760913@nixpkgs.nixlore.dev>
In-Reply-To: <307792.patch.4c17a9acc7e5@nixpkgs.nixlore.dev>
References: <307792@nixpkgs.nixlore.dev> <307792.patch.4c17a9acc7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307792#discussion_r1583760913
X-GitHub-Login: AndersonTorres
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

Add a `# comment` why the patch is needed.

https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/missing-patch-comment.md
