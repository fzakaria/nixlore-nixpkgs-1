From: "BenChand" <BenChand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgpkg: init at 0.43.1
Date: Mon, 02 Sep 2024 09:42:29 +0000
Message-ID: <336558.rc1740624817@nixpkgs.nixlore.dev>
In-Reply-To: <336558.rc1740612039@nixpkgs.nixlore.dev>
References: <336558@nixpkgs.nixlore.dev> <336558.rc1740612039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336558#discussion_r1740624817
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

It was suggested here to avoid `rec` so now I'm unsure which one to go with 😄 

https://github.com/NixOS/nixpkgs/pull/336558#discussion_r1727435400
