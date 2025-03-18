From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Tue, 18 Mar 2025 16:29:59 +0000
Message-ID: <374527.rc2001470047@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.4c84f4f3b455@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.4c84f4f3b455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2001470047
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "GMP" true)
> +    (lib.cmakeBool "QUADMATH" true)
> +    (lib.cmakeBool "TBB" true)
> +    (lib.cmakeBool "TBB_DOWNLOAD" false)
> +    (lib.cmakeBool "SOPLEX" false)

Please put a comment why this is disabled. Would it be redundant with the scipopt-soplex package?
