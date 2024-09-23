From: "BenChand" <BenChand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgpkg: init at 0.43.1
Date: Mon, 23 Sep 2024 08:17:42 +0000
Message-ID: <336558.rc1770953684@nixpkgs.nixlore.dev>
In-Reply-To: <336558.rc1740612039@nixpkgs.nixlore.dev>
References: <336558@nixpkgs.nixlore.dev> <336558.rc1740612039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336558#discussion_r1770953684
X-GitHub-Login: BenChand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgpkg/package.nix b/pkgs/by-name/im/imgpkg/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "carvel-dev";
> +    repo = "imgpkg";
> +    rev = "v${version}";
> +    hash = "sha256-n8v27FpFpx0PBu/cCHgq128+fAjSGTEdLCG/g7MHCVg";
> +  };
> +in
> +buildGoModule {
> +  inherit pname version src;

I can't see any info in the contribution guidelines for either avoiding or adhering to `rec` as a pattern. @SuperSandro2000 @SigmaSquadron can we agree on a style to approve? I'd quite like to get this merged so I can add some other missing packages
