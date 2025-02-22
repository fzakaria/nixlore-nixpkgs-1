From: "leNEKO" <leNEKO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_bitwig:_5.2.7_=E2=86=92_5.3.1?=
Date: Sat, 22 Feb 2025 00:14:23 +0000
Message-ID: <383776.rc1966340881@nixpkgs.nixlore.dev>
In-Reply-To: <383776.patch.69c3800390e2@nixpkgs.nixlore.dev>
References: <383776@nixpkgs.nixlore.dev> <383776.patch.69c3800390e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383776#discussion_r1966340881
X-GitHub-Login: leNEKO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
> @@ -123,17 +121,17 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  meta = with lib; {
> +  meta = {

(I am pretty new in reviewing nixpkgs code, is there some reason getting rid of the `with` ?)
