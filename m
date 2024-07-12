From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Fri, 12 Jul 2024 02:12:46 +0000
Message-ID: <325630.rc1675014741@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1669276297@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1669276297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1675014741
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +      libsvm
> +      libgeotiff
> +      muparser
> +      muparserx
> +      opencv
> +      perl
> +      python3
> +      python3.pkgs.numpy

Thanks @jackyliu16 !

I basically followed similar [here](https://github.com/imincik/geospatial-nix/pull/501/files#diff-54bc19ec14bda80b39099b1f8f3b3ec76284cf719537c260db62432eabab4c61). So I assume then this is fine!
