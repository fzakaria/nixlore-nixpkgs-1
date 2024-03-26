From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vep: init at 110
Date: Tue, 26 Mar 2024 22:11:29 +0000
Message-ID: <283317.rc1540170629@nixpkgs.nixlore.dev>
In-Reply-To: <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
References: <283317@nixpkgs.nixlore.dev> <283317.patch.f7dea4207ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283317#discussion_r1540170629
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vep/package.nix b/pkgs/by-name/ve/vep/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    owner = "Ensembl";
> +    repo = pname;
> +    rev = "release/110.0";
> +    sha256 = "sha256-H0F6C+pq+w92uQ0+E3GR2MpOmC41qa+40ORHIsqtvfI=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildPhase = "";

```suggestion
  dontBuild = true;
```
