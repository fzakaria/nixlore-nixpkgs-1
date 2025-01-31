From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Fri, 31 Jan 2025 22:07:59 +0000
Message-ID: <376129.rc1938034035@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938034035
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix b/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pyre-extensions
> +    typing-extensions
> +    setuptools
> +    tqdm
> +    tabulate
> +  ];
> +
> +  doCheck = false;

Add a comment for why you disabled the tests.
