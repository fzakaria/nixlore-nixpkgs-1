From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib25519: 20240321 -> 20241004, add update script, add version test script
Date: Thu, 12 Dec 2024 19:07:43 +0000
Message-ID: <350211.rc1882737884@nixpkgs.nixlore.dev>
In-Reply-To: <350211.patch.6896c88c1b6a@nixpkgs.nixlore.dev>
References: <350211@nixpkgs.nixlore.dev> <350211.patch.6896c88c1b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350211#discussion_r1882737884
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
> @@ -31,7 +37,10 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postConfigure
>    '';
>  
> -  nativeBuildInputs = [ python3 ];
> +  nativeBuildInputs = [
> +    python3
> +    valgrind

Why is `valgrind` necessary?
