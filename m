From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Sun, 31 Mar 2024 10:23:19 +0000
Message-ID: <283317.rc1545596768@nixpkgs.nixlore.dev>
In-Reply-To: <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1545596768
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    ++ [
> +      ensembl-xs
> +      ensembl
> +      ensembl-funcgen
> +      ensembl-io
> +      ensembl-variation
> +    ];
> +  propagatedBuildInputs = [ pkgs.htslib ];

Add `htslib` to the top-level parameters instead of getting it from `pkgs`.
