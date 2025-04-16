From: "Siegema" <Siegema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Python supabase
Date: Wed, 16 Apr 2025 13:55:24 +0000
Message-ID: <398562.rc2046997462@nixpkgs.nixlore.dev>
In-Reply-To: <398562.rc2042990458@nixpkgs.nixlore.dev>
References: <398562@nixpkgs.nixlore.dev> <398562.rc2042990458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398562#discussion_r2046997462
X-GitHub-Login: Siegema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/supafunc/default.nix b/pkgs/development/python-modules/supafunc/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    h2
> +  ];
> +
> +  build-system = [ poetry-core ];
> +
> +  pythonImportsCheck = [ "supafunc" ];
> +
> +  # tests are not in pypi package

for these packages when I import from github. They don't run the tests. I checked how they're running it and they aren't just running just pytest tests. Other python packages I've checked aren't configuring their own checkphases they just set docheck=false so what's usually required.
