From: "pmeinhold" <pmeinhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Fri, 21 Mar 2025 09:15:19 +0000
Message-ID: <374527.rc2007155120@nixpkgs.nixlore.dev>
In-Reply-To: <374527.rc2001458211@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.rc2001458211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2007155120
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [
> +    scipopt-scip
> +    mpi
> +    zlib
> +  ];
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ fettgoenner ];

Will add this for each package.
