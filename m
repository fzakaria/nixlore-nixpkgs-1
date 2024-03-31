From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Sun, 31 Mar 2024 10:35:26 +0000
Message-ID: <283317.rc1545600368@nixpkgs.nixlore.dev>
In-Reply-To: <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1545600368
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +      ensembl-io
> +      ensembl-variation
> +    ];
> +  propagatedBuildInputs = [ pkgs.htslib ];
> +  src = fetchFromGitHub {
> +    owner = "Ensembl";
> +    repo = pname;
> +    rev = "release/110.0";

```suggestion
    rev = "release/${version}";
```
