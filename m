From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: add `passthru.updateScript`
Date: Fri, 20 Jun 2025 00:09:36 +0000
Message-ID: <402044.rc2157804989@nixpkgs.nixlore.dev>
In-Reply-To: <402044.patch.83f86863280f@nixpkgs.nixlore.dev>
References: <402044@nixpkgs.nixlore.dev> <402044.patch.83f86863280f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402044#discussion_r2157804989
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -22,12 +22,12 @@
> [...]
>    git,
> +  nix-update-script,
>    enableSystemdResolved ? true,
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "openvpn3";
> -  # also update openvpn3-core

has openvpn3-core been removed?
