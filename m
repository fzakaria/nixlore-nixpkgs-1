From: "nash-pillai" <nash-pillai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dirbuster: fix usage with wordlists package
Date: Sun, 18 Aug 2024 03:12:24 +0000
Message-ID: <334496.rc1720883552@nixpkgs.nixlore.dev>
In-Reply-To: <334496.rc1716157139@nixpkgs.nixlore.dev>
References: <334496@nixpkgs.nixlore.dev> <334496.rc1716157139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334496#discussion_r1720883552
X-GitHub-Login: nash-pillai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirbuster/package.nix b/pkgs/by-name/di/dirbuster/package.nix
> @@ -47,9 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
>      cp -r lib/ $out/share/java/lib/
>  
>      # Copy wordlists
> -    mkdir -p $out/share/dirbuster
> +    mkdir -p $out/share/{dirbuster,wordlists}
>      for f in *.txt; do
>        cp $f $out/share/dirbuster/
> +      cp $f $out/share/wordlists/

done
