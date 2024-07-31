From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.lox: init at 0.12.0
Date: Wed, 31 Jul 2024 15:25:23 +0000
Message-ID: <331174.rc1698709506@nixpkgs.nixlore.dev>
In-Reply-To: <331174.rc1698379206@nixpkgs.nixlore.dev>
References: <331174@nixpkgs.nixlore.dev> <331174.rc1698379206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331174#discussion_r1698709506
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "BrianPugh";
> +    repo = "lox";
> +    rev = "v${version}";
> +    hash = "sha256-Iv3ZdfsvFLU6lhlH1n+eQ+KIrXESsnC1S2lVFnKFV08=";
> +  };
> +
> +  propagatedBuildInputs = [ pathos ];

I'm not sure which of those you are saying "yes" to. The link you provide no longer brings up propagatedBuildInputs except to say "see the propagatedBuildInputs section" which appears to be missing. So I'm guessing that it is now deprecated in favor of dependencies?
