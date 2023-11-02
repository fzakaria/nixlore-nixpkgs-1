From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Thu, 02 Nov 2023 07:45:47 +0000
Message-ID: <264799.rc1379703691@nixpkgs.nixlore.dev>
In-Reply-To: <264799.r1709612018@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.r1709612018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r1379703691
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bellepoule/default.nix b/pkgs/applications/misc/bellepoule/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, qrencode
> +, json-glib
> +, php82
> +, libwebsockets
> +, openssl
> +}:
> +
> +stdenv.mkDerivation rec {

Please use `finalAttrs` idiom instead of `rec`
https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
