From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] decent-sampler: init at 1.9.4
Date: Thu, 21 Dec 2023 02:40:24 +0000
Message-ID: <275535.rc1433387180@nixpkgs.nixlore.dev>
In-Reply-To: <275535.rc1433141726@nixpkgs.nixlore.dev>
References: <275535@nixpkgs.nixlore.dev> <275535.rc1433141726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275535#discussion_r1433387180
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decent-sampler/package.nix b/pkgs/by-name/de/decent-sampler/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  inherit pname version;
> +
> +  targetPkgs = pkgs: [
> +    alsa-lib
> +    decent-sampler
> +    freetype
> +    nghttp2
> +  ] ++ libs;

fair point...
