From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaymux: init at 1.0
Date: Wed, 27 Mar 2024 08:08:54 +0000
Message-ID: <299286.rc1540634336@nixpkgs.nixlore.dev>
In-Reply-To: <299286.rc1540628763@nixpkgs.nixlore.dev>
References: <299286@nixpkgs.nixlore.dev> <299286.rc1540628763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299286#discussion_r1540634336
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaymux/package.nix b/pkgs/by-name/sw/swaymux/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    domain = "git.grimmauld.de";
> +    owner = "Grimmauld";
> +    repo = "swaymux";
> +    hash = "sha256-M85pqfYnYeVPTZXKtjg/ks5LUl3u2onG9Nfn8Xs+BSA=";
> +  };
> +
> +  buildInputs = [ qt6.qtwayland cmake nlohmann_json qtbase];
> +  nativeBuildInputs = [ cmake qt6.wrapQtAppsHook ];

no, and fixed. Also missed the fact qt6.qtbase should be used, as well as reduced the arguments requested.
