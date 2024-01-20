From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libewf-legacy: init at 20140814
Date: Sat, 20 Jan 2024 19:17:01 +0000
Message-ID: <278342.rc1460620619@nixpkgs.nixlore.dev>
In-Reply-To: <278342.rc1445928230@nixpkgs.nixlore.dev>
References: <278342@nixpkgs.nixlore.dev> <278342.rc1445928230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278342#discussion_r1460620619
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libewf-legacy/default.nix b/pkgs/development/libraries/libewf-legacy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "20140814";
> +  pname = "libewf-ewf";
> +
> +  src = fetchurl {
> +    url = "https://github.com/libyal/libewf-legacy/releases/download/${version}/libewf-${version}.tar.gz";

Maybe the original expressions for libewf  was too old.
