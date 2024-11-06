From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.docling-parse: init at 2.0.2
Date: Wed, 06 Nov 2024 17:40:31 +0000
Message-ID: <353183.rc1831465768@nixpkgs.nixlore.dev>
In-Reply-To: <353183.rc1826889861@nixpkgs.nixlore.dev>
References: <353183@nixpkgs.nixlore.dev> <353183.rc1826889861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353183#discussion_r1831465768
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mean-average-precision/default.nix b/pkgs/development/python-modules/mean-average-precision/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    numpy
> +    pandas
> +  ];
> +
> +  pythonImportsCheck = [
> +    "mean_average_precision"
> +  ];
> +

In those cases, we usually explicitly add `doCheck = false;` and a comment that says that there are no tests.
Not a blocker here of course.
