From: "pmeinhold" <pmeinhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scipoptsuite: init at 9.2.1
Date: Mon, 20 Jan 2025 09:36:11 +0000
Message-ID: <374527.rc1922085223@nixpkgs.nixlore.dev>
In-Reply-To: <374527.rc1921002971@nixpkgs.nixlore.dev>
References: <374527@nixpkgs.nixlore.dev> <374527.rc1921002971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374527#discussion_r1922085223
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scipopt-ug/package.nix b/pkgs/by-name/sc/scipopt-ug/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  scipopt-scip,
> +  zlib,
> +  mpi,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "scipopt-ug";
> +  version = "1.0.0-beta6";

The packages in the optimization suite have their own versions. UG is still in beta at 1.0.0.

The version of the whole suite only follows the version of `scipopt-scip` as far as I know.
