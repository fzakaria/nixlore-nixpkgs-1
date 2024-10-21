From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin: 27.0 -> 28.0
Date: Mon, 21 Oct 2024 14:48:57 +0000
Message-ID: <347905.rc1808975797@nixpkgs.nixlore.dev>
In-Reply-To: <347905.patch.ee838247d4f1@nixpkgs.nixlore.dev>
References: <347905@nixpkgs.nixlore.dev> <347905.patch.ee838247d4f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347905#discussion_r1808975797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
> @@ -33,31 +34,23 @@ let
> [...]
>      rev = "v${version}";
> -    sha256 = "0f6vi2k5xvjrhiazfjcd4aj246dfcg51xsnqb9wdjl41cg0ckwmf";
> +    sha256 = "0kl7nq62362clgzxwwd5c256xnaar4ilxcvbralazxg47zv95r11";
>    };
>  
> -  patches = [
> -    # upnp: add compatibility for miniupnpc 2.2.8
> -    (fetchpatch2 {

Please remove the unused fetchpatch2 from inputs.
