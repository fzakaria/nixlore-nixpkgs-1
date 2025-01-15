From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.neurokit2: init at 0.2.10 and python312Packages.biosppy: init at 2.2.2
Date: Wed, 15 Jan 2025 07:00:31 +0000
Message-ID: <371449.rc1916032191@nixpkgs.nixlore.dev>
In-Reply-To: <371449.rc1916027994@nixpkgs.nixlore.dev>
References: <371449@nixpkgs.nixlore.dev> <371449.rc1916027994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371449#discussion_r1916032191
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/neurokit2/default.nix b/pkgs/development/python-modules/neurokit2/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  dependencies = [
> +    scipy
> +    scikit-learn
> +    pandas
> +    matplotlib
> +    requests
> +    cvxopt
> +    biosppy

That might very well be the case. I always wonder if this is part of the documentation or not.
