From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Sat, 21 Jun 2025 05:32:10 +0000
Message-ID: <417378.rc2159877166@nixpkgs.nixlore.dev>
In-Reply-To: <417378.rc2159815439@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev> <417378.rc2159815439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#discussion_r2159877166
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/misaki/default.nix b/pkgs/development/python-modules/misaki/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +      spacy
> +      spacy-curated-transformers
> +      # underthesea -- not packaged as of 2025-06-16
> +    ];
> +    # he = [ mishkal-hebrew ]; -- not packaged as of 2025-06-16
> +  };
> +
> +  nativeCheckInputs = [ phonemizer ];

The package doesn't have a test suite, but phonemizer is necessary for the pythonImportsCheck to pass. I agree this is confusing and added a comment to clarify
