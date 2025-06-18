From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{kokoro, misaki}: init at 0-unstable-2025-06-16
Date: Wed, 18 Jun 2025 03:52:10 +0000
Message-ID: <417378.rc2153580790@nixpkgs.nixlore.dev>
In-Reply-To: <417378.patch.1bd1a4c5fa21@nixpkgs.nixlore.dev>
References: <417378@nixpkgs.nixlore.dev> <417378.patch.1bd1a4c5fa21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417378#discussion_r2153580790
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kokoro/default.nix b/pkgs/development/python-modules/kokoro/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    loguru
> +    misaki
> +    numpy
> +    torch
> +    transformers
> +  ] ++ misaki.optional-dependencies.en; # kokoro depends on misaki[en]
> +
> +  checkInputs = [ pytestCheckHook ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook ];
```
