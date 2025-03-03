From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mesa: 24.3.4 -> 25.0.1
Date: Mon, 03 Mar 2025 23:13:21 +0000
Message-ID: <383432.rc1978370478@nixpkgs.nixlore.dev>
In-Reply-To: <383432.patch.4e009205b771@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev> <383432.patch.4e009205b771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432#discussion_r1978370478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
> @@ -27,18 +27,6 @@ stdenv.mkDerivation {
>      meta
>      ;
>  
> -  # Darwin build fixes. FIXME: remove in 25.1.
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
