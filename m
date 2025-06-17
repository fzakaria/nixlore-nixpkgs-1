From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests: 2.32.3 -> 2.32.4
Date: Tue, 17 Jun 2025 16:28:22 +0000
Message-ID: <416500.rc2152696272@nixpkgs.nixlore.dev>
In-Reply-To: <416500.patch.627d42acfb6a@nixpkgs.nixlore.dev>
References: <416500@nixpkgs.nixlore.dev> <416500.patch.627d42acfb6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416500#discussion_r2152696272
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
> @@ -17,27 +18,28 @@
> [...]
>      # https://github.com/psf/requests/pull/6731
>      ./ca-load-regression.patch
> -
> -    # https://seclists.org/fulldisclosure/2025/Jun/2
> -    ./CVE-2024-47081.patch
>    ];
>  
> +  pyproject = true;

This goes below `version`.
