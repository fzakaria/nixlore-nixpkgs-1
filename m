From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Wed, 25 Jun 2025 09:29:13 +0000
Message-ID: <398562.rc2166264018@nixpkgs.nixlore.dev>
In-Reply-To: <398562.rc2042988600@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.rc2042988600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2166264018
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gotrue/default.nix b/pkgs/development/python-modules/gotrue/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pydantic
> +    pyjwt
> +    pytest-mock
> +  ];
> +
> +  pythonImportsCheck = [ "gotrue" ];
> +
> +  # test aren't in pypi package

Could this be pulled from the source repo with the tests ? @Siegema  
Or do they all fails for all the package in this PR and thus need to be ignored ?
