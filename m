From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Tue, 25 Nov 2025 12:23:19 +0000
Message-ID: <357208.rc2559802881@nixpkgs.nixlore.dev>
In-Reply-To: <357208.patch.2aaa09c7f095@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev> <357208.patch.2aaa09c7f095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#discussion_r2559802881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -1,76 +1,115 @@
> [...]
> +    matplotlib
> +    pillow
> +    pydot
> +    pylatexenc
> +    seaborn
>    ];
> +  crosstalkPackages = [ z3-solver ];
> +  cspLayoutPackages = [ python-constraint ];

Are those optional features? If so we should place them under optional-dependencies.
