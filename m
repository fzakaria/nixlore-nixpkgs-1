From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.milc: 1.8.0 -> 1.9.1
Date: Mon, 03 Feb 2025 20:38:20 +0000
Message-ID: <375387.rc1939993370@nixpkgs.nixlore.dev>
In-Reply-To: <375387.rc1938561163@nixpkgs.nixlore.dev>
References: <375387@nixpkgs.nixlore.dev> <375387.rc1938561163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375387#discussion_r1939993370
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/milc/default.nix b/pkgs/development/python-modules/milc/default.nix
> @@ -2,42 +2,71 @@
> [...]
>      semver
>    ];
>  
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # Run tests
> +    nose2 -v

Yes, done
