From: "naufik" <naufik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.marqo: init at 3.11.0
Date: Wed, 12 Mar 2025 08:23:07 +0000
Message-ID: <335519.rc1990928228@nixpkgs.nixlore.dev>
In-Reply-To: <335519.rc1912058268@nixpkgs.nixlore.dev>
References: <335519@nixpkgs.nixlore.dev> <335519.rc1912058268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335519#discussion_r1990928228
X-GitHub-Login: naufik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marqo/default.nix b/pkgs/development/python-modules/marqo/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  dependencies = [
> +    packaging
> +    pydantic
> +    requests
> +    typing-extensions
> +    requests-mock

Suggestion implemented. This now respects `setup.py` (except for urllib3 which we relax)
