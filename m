From: "ohbe1jacobi" <ohbe1jacobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] namida: init at 0.5.0
Date: Mon, 14 Oct 2024 23:09:15 +0000
Message-ID: <346285.rc1800216584@nixpkgs.nixlore.dev>
In-Reply-To: <346285.rc1798984696@nixpkgs.nixlore.dev>
References: <346285@nixpkgs.nixlore.dev> <346285.rc1798984696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346285#discussion_r1800216584
X-GitHub-Login: ohbe1jacobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namida/package.nix b/pkgs/by-name/na/namida/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    # Provided by environment variables in this nixpkg instead
> +    ./make_deterministic.patch
> +  ];
> +
> +  # Set the git revision and build datetime declaritively
> +  env = {
> +    GIT_HASH = src.rev;
> +    NAMIDA_COMPILE_DT = "2024-10-13 12:00:00"; # Date this package was committed

Timestamp fixed.  

>Niche

It is a bit niche, but I think it may be a bit more fair to look at the interest in the Tsunami protocol [in general](https://github.com/search?q=tsunami+udp&type=repositories&s=stars&o=desc).  It is used a bit more in internal data center networks and other situations where TCP can be congested or otherwise constrained (satellite based networks for example).

Neither use case is likely to generate much activity in public repositories.
