From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sun, 02 Feb 2025 15:45:45 +0000
Message-ID: <376129.rc1938521186@nixpkgs.nixlore.dev>
In-Reply-To: <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938521186
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    # -- tests/metrics/functional/text/test_perplexity.py --
> +    # AssertionError: Scalars are not close!
> +    # Expected 3.537154912949 but got 3.53715443611145
> +    "--deselect=tests/metrics/functional/text/test_perplexity.py::Perplexity::test_perplexity_with_ignore_index"
> +  ];
> +
> +  meta = {
> +    description = "Rich collection of performant PyTorch model metrics, a simple interface to create new metrics, a toolkit to facilitate metric computation in distributed training and tools for PyTorch model evaluations";

That's a bit long for description. Please shorten it
