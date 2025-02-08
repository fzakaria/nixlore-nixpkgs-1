From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wildfly: init 24.0.1
Date: Sat, 08 Feb 2025 20:09:08 +0000
Message-ID: <380385.rc1947939818@nixpkgs.nixlore.dev>
In-Reply-To: <380385.patch.6dec9eee60da@nixpkgs.nixlore.dev>
References: <380385@nixpkgs.nixlore.dev> <380385.patch.6dec9eee60da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380385#discussion_r1947939818
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wildfly/package.nix b/pkgs/by-name/wi/wildfly/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  writeScript,
> +  nixosTests,
> +  jq,
> +  cacert,
> +  curl,
> +}:
> +
> +stdenv.mkDerivation rec {

use finalAttrs pattern
