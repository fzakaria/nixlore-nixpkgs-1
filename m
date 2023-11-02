From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] braa: init at 0.82
Date: Thu, 02 Nov 2023 21:47:29 +0000
Message-ID: <265083.rc1380816939@nixpkgs.nixlore.dev>
In-Reply-To: <265083.rc1380804137@nixpkgs.nixlore.dev>
References: <265083@nixpkgs.nixlore.dev> <265083.rc1380804137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265083#discussion_r1380816939
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/braa/package.nix b/pkgs/by-name/br/braa/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "braa";
> +  version = "0.82";
> +
> +  src = fetchurl {
> +    url = "http://s-tech.elsat.net.pl/${pname}/${pname}-${version}.tar.gz";
> +    sha256 = "d650d34cdf30fcbbbbf4e4f11c8f5d51fd5caa3cca58d620fa1d978b8c18919c";
> +  };

@h7x4 that hash would be incorrect regardless fyi
