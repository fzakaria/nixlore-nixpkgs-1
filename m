From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inflow: init at 1.0.1
Date: Mon, 01 Apr 2024 17:33:49 +0000
Message-ID: <283958.rc1546629120@nixpkgs.nixlore.dev>
In-Reply-To: <283958.rc1546424797@nixpkgs.nixlore.dev>
References: <283958@nixpkgs.nixlore.dev> <283958.rc1546424797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283958#discussion_r1546629120
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inflow/package.nix b/pkgs/by-name/in/inflow/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-xKUqkrPwITai8g6U1NiNieAip/AzISgFfFtvR30hLNk=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    $CXX -Wall -Wpedantic -Wextra -O3 -o inflow inflow.cpp

Nevermind. Adding `-O3` is accepted.
