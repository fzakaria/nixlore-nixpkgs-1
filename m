From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] application-title-bar: init at 0.6.2
Date: Sun, 09 Jun 2024 18:58:18 +0000
Message-ID: <318103.rc1632371761@nixpkgs.nixlore.dev>
In-Reply-To: <318103.rc1632294801@nixpkgs.nixlore.dev>
References: <318103@nixpkgs.nixlore.dev> <318103.rc1632294801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318103#discussion_r1632371761
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/application-title-bar/package.nix b/pkgs/by-name/ap/application-title-bar/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "antroids";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-KKODCfLL+T4NdflxUFP++TO3OtQWJpLHAnUVqmvIzrg=";
> +  };
> +
> +  buildInputs = with pkgs.kdePackages; [qttools kconfig];

Done
