From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 17 Mar 2025 19:06:47 +0000
Message-ID: <388463.rc1999447123@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.0f3e6037500c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r1999447123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
> @@ -0,0 +1,63 @@
> [...]
> +in
> +stdenv.mkDerivation rec {
> +  pname = "dovecot-pigeonhole";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url =
> +      if lib.versionAtLeast version "2.4" then

We should move this into the arguments file probably
