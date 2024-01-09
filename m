From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redbean: init at 2.2
Date: Tue, 09 Jan 2024 10:20:25 +0000
Message-ID: <278907.rc1445898474@nixpkgs.nixlore.dev>
In-Reply-To: <278907.rc1442909633@nixpkgs.nixlore.dev>
References: <278907@nixpkgs.nixlore.dev> <278907.rc1442909633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278907#discussion_r1445898474
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/redbean/package.nix b/pkgs/by-name/ra/redbean/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchurl {
> +    url = "https://redbean.dev/redbean-${version}.com";
> +    sha256 = "db8fc7cc5a7703b7ccb830a366eb69e728fc7892fd3ecc093c089d837aa5b91b";
> +  };
> +
> +  unpackPhase = "cp $src redbean.com";
> +
> +  nativeBuildInputs = [];

done
