From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Wed, 25 Jun 2025 17:53:24 +0000
Message-ID: <417378.rc2167293428@nixpkgs.nixlore.dev>
In-Reply-To: <417378.patch.b08e5d1b4b45@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev> <417378.patch.b08e5d1b4b45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#discussion_r2167293428
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/misaki/default.nix b/pkgs/development/python-modules/misaki/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +      spacy-curated-transformers
> +      # underthesea -- not packaged as of 2025-06-16
> +    ];
> +    # he = [ mishkal-hebrew ]; -- not packaged as of 2025-06-16
> +  };
> +
> +  # Package does not have tests as of 2025-06-16, but phonemizer is required for
> +  # pythonImportsCheck.

Shouldn't it be in upstream's dependencies then?
