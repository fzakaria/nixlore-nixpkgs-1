From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgpkg: init at 0.43.1
Date: Wed, 11 Sep 2024 17:37:04 +0000
Message-ID: <336558.rc1755224126@nixpkgs.nixlore.dev>
In-Reply-To: <336558.rc1740612039@nixpkgs.nixlore.dev>
References: <336558@nixpkgs.nixlore.dev> <336558.rc1740612039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336558#discussion_r1755224126
X-GitHub-Login: SigmaSquadron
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

`rec` is an antipattern, is it not?
