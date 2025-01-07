From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Tue, 07 Jan 2025 19:01:39 +0000
Message-ID: <371449.rc1905918482@nixpkgs.nixlore.dev>
In-Reply-To: <371449.patch.81af87439337@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.patch.81af87439337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1905918482
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neurokit2/default.nix b/pkgs/development/python-modules/neurokit2/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    pandas
> +    matplotlib
> +    requests
> +    cvxopt
> +    biosppy
> +  ];
> +
> +  # Skipped tests cause they get stuck after the fifth one

In this case explicitly set `doCheck = false` followed by your comment
