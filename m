From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Tue, 18 Mar 2025 16:10:57 +0000
Message-ID: <374527.rc2001421863@nixpkgs.nixlore.dev>
In-Reply-To: <374527.patch.13964df9c5c4@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.patch.13964df9c5c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r2001421863
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  mpi,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "scipopt-ug";
> +  version = "1.0.0-beta6";
> +
> +  # Take the SCIPOptSuite source since no other source exists publicly.

Wait, they only publish this tool as part of the release tarball? Do they explain why?
