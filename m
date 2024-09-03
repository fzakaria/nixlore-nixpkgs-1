From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/nixpkgs-vet: 0.1.2 -> 0.1.4
Date: Tue, 03 Sep 2024 21:02:03 +0000
Message-ID: <339119.rc1742688385@nixpkgs.nixlore.dev>
In-Reply-To: <339119.patch.89cbfde96de1@nixpkgs.nixlore.dev>
References: <339119@nixpkgs.nixlore.dev> <339119.patch.89cbfde96de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339119#discussion_r1742688385
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nixpkgs-vet.yml b/.github/workflows/nixpkgs-vet.yml
> @@ -1,42 +1,30 @@
> -# Checks pkgs/by-name (see pkgs/by-name/README.md)
> -# using the nixpkgs-check-by-name tool (see https://github.com/NixOS/nixpkgs-check-by-name)
> -#
> -# When you make changes to this workflow, also update pkgs/test/check-by-name/run-local.sh adequately
> +# Checks pkgs/by-name (see pkgs/by-name/README.md) using the `nixpkgs-vet` tool (see https://github.com/NixOS/nixpkgs-vet)
> +# When you make changes to this workflow, please also update `ci/nixpkgs-vet.sh` to reflect the impact of your work to the CI.
>  name: Check pkgs/by-name

Oh just noticed that this would also be good to change
