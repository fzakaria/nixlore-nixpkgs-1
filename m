From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbugs: switch to new upstream
Date: Sun, 17 Nov 2024 17:29:29 +0000
Message-ID: <316714.rc1845544954@nixpkgs.nixlore.dev>
In-Reply-To: <316714.patch.6a0e9fede34c@nixpkgs.nixlore.dev>
References: <316714@nixpkgs.nixlore.dev> <316714.patch.6a0e9fede34c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316714#discussion_r1845544954
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -1,22 +1,28 @@
> [...]
> +    rev = "cd921342ba13ee89ee60f9aebd2e96c42bd59ae3";
> +    sha256 = "sha256-11LrScN1kvtq0Fo7RWGjbQO0U5b5brCbipl5pdZnrFs=";
>    };
>  
>    meta = with lib; {
> -    description = "Open source program for Bayesian modelling based on MCMC";
> +    description = "OpenBUGS is a software package for performing Bayesian analysis and
> +simulation using Markov Chain Monte Carlo.";

```suggestion
    description = "Software package for performing Bayesian analysis and simulation using Markov Chain Monte Carlo";
```
