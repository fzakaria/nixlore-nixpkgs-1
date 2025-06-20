From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: add `passthru.updateScript`
Date: Fri, 20 Jun 2025 11:58:23 +0000
Message-ID: <402044.rc2158792728@nixpkgs.nixlore.dev>
In-Reply-To: <402044.rc2157804989@nixpkgs.nixlore.dev>
References: <402044@nixpkgs.nixlore.dev> <402044.rc2157804989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402044#discussion_r2158792728
X-GitHub-Login: JarvisCraft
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

It was an accidental comment of mine which was not relative for some time. Core is still added as a git subrepo and does not need any manual manipulations.
