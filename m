From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Thu, 27 Mar 2025 13:07:33 +0000
Message-ID: <358647.rc2016543752@nixpkgs.nixlore.dev>
In-Reply-To: <358647.rc2015138867@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.rc2015138867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r2016543752
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastapi-dls/package.nix b/pkgs/by-name/fa/fastapi-dls/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    ]
> +    ++ uvicorn.optional-dependencies.standard
> +  );
> +
> +  version = "1.5.2";
> +
> +in
> +python3.pkgs.buildPythonApplication {

Doesn't really matter here. pythonEnv is used in postInstall and only has runtime dependencies.
