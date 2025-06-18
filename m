From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdqsort: init at unstable-2021-03-14
Date: Wed, 18 Jun 2025 11:09:25 +0000
Message-ID: <417794.rc2154325872@nixpkgs.nixlore.dev>
In-Reply-To: <417794.rc2154309115@nixpkgs.nixlore.dev>
References: <417794@nixpkgs.nixlore.dev> <417794.rc2154309115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417794#discussion_r2154325872
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdqsort/package.nix b/pkgs/by-name/pd/pdqsort/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/pkgconfig $out/include
> +    cp -r *.h $out/include/
> +  '';
> +
> +  # The benchmark takes too long to run as a regular checkPhase here.

4-5 minutes
