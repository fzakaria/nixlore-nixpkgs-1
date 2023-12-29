From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backgroundremover: init at 0.2.6
Date: Fri, 29 Dec 2023 02:17:02 +0000
Message-ID: <277394.rc1437951122@nixpkgs.nixlore.dev>
In-Reply-To: <277394.patch.32e7476d0207@nixpkgs.nixlore.dev>
References: <277394@nixpkgs.nixlore.dev> <277394.patch.32e7476d0207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277394#discussion_r1437951122
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "chrissimpkins";
> +    repo = "hsh";
> +    rev = "v${version}";
> +    hash = "sha256-bAAytoidFHH2dSXqN9aqBd2H4p/rwTWXIZa1t5Djdz0=";
> +  };
> +
> +  propagatedBuildInputs = [ commandlines ];
> +

Please enable `pythonImportsCheck`.
