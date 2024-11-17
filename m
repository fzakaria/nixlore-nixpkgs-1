From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbugs: switch to new upstream
Date: Sun, 17 Nov 2024 17:59:27 +0000
Message-ID: <316714.rc1845550261@nixpkgs.nixlore.dev>
In-Reply-To: <316714.patch.6a0e9fede34c@nixpkgs.nixlore.dev>
References: <316714@nixpkgs.nixlore.dev> <316714.patch.6a0e9fede34c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316714#discussion_r1845550261
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/openbugs/default.nix b/pkgs/applications/science/machine-learning/openbugs/default.nix
> @@ -1,22 +1,28 @@
> [...]
>    meta = with lib; {
> -    description = "Open source program for Bayesian modelling based on MCMC";
> +    description = "OpenBUGS is a software package for performing Bayesian analysis and
> +simulation using Markov Chain Monte Carlo.";
>      homepage = "https://www.mrc-bsu.cam.ac.uk/software/bugs/openbugs/";
> -    maintainers = with maintainers; [ andresnav ];
> +    changelog = "https://github.com/jsta/openbugs/blob/master/ChangeLog";
> +    platforms = [ "i686-linux" "x86_64-linux"];

```suggestion
    platforms = [ "i686-linux" "x86_64-linux" ];
```
