From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdome2: remove gdome2
Date: Sun, 29 Dec 2024 18:15:41 +0000
Message-ID: <369189.rc1899173407@nixpkgs.nixlore.dev>
In-Reply-To: <369189.patch.bfdd7b19299a@nixpkgs.nixlore.dev>
References: <369189@nixpkgs.nixlore.dev> <369189.patch.bfdd7b19299a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369189#discussion_r1899173407
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
> @@ -86,7 +82,7 @@ stdenv.mkDerivation rec {
>    enableParallelBuilding = true;
>  
>    meta = with lib; {
> -    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
> +    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;

It builds fine on `aarch64-linux` now, so this can just be dropped (in a separate commit, please).
