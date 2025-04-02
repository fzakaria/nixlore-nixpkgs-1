From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: fix openvpn; refactor install and fixup
Date: Wed, 02 Apr 2025 19:40:48 +0000
Message-ID: <394130.rc2025477508@nixpkgs.nixlore.dev>
In-Reply-To: <394130.patch.b4fc0f82bc03@nixpkgs.nixlore.dev>
References: <394130@nixpkgs.nixlore.dev> <394130.patch.b4fc0f82bc03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394130#discussion_r2025477508
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amnezia-vpn/package.nix b/pkgs/by-name/am/amnezia-vpn/package.nix
> @@ -107,31 +105,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  qtWrapperArgs = [
> -    ''--prefix PATH : ${
> -      lib.makeBinPath [
> -        procps
> -        iproute2
> -        sudo
> -      ]

Are these only used by the daemon then?
