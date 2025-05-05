From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Mon, 05 May 2025 05:52:21 +0000
Message-ID: <403862.rc2072873133@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072373627@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072373627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072873133
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeDir = "../dev";
> +
> +  cmakeFlags = lib.optionals (buildExamples) [ "-DBUILD_EXAMPLES=ON" ] ++
> +               lib.optionals (buildTests)    [ "-DBUILD_TESTS=ON" ] ++

In purpose of learning:
Why I should use `finalAttrs.doCheck` vs `doCheck`?

Thank you!
