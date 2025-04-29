From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Tue, 29 Apr 2025 12:52:23 +0000
Message-ID: <397658.rc2066273864@nixpkgs.nixlore.dev>
In-Reply-To: <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.patch.795f25b77353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2066273864
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +          owner = "modelica";
> +          repo = name;
> +          rev = "v${version}";
> +          hash = "sha256-FeDKYcm9K670q1FGqy41Tp2Ag8p2JidH4z78zpHOngw=";
> +        };
> +
> +        nativeBuildInputs = [ cmake ];
> +      };

Maybe this package could be useful for others? And can be a bit more easily accessible by putting it in `passthru.reference-fmus` for example? Or maybe straight in `pkgs/by-name`
