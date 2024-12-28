From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ISSUE_TEMPLATE: convert into YAML forms
Date: Sat, 28 Dec 2024 07:05:50 +0000
Message-ID: <368656.rc1898853605@nixpkgs.nixlore.dev>
In-Reply-To: <368656.rc1898786330@nixpkgs.nixlore.dev>
References: <368656@nixpkgs.nixlore.dev> <368656.rc1898786330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368656#discussion_r1898853605
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/unreproducible_package.yml b/.github/ISSUE_TEMPLATE/unreproducible_package.yml
> @@ -0,0 +1,180 @@
> [...]
> +
> +        This step will build the package. Specific arguments are passed to the command
> +        to keep the build artifacts so we can compare them in case of differences.
> +
> +        Execute the following command:
> +
> +        ```
> +        nix-build '<nixpkgs>' -A <package> && nix-build '<nixpkgs>' -A <package> --check --keep-failed

That was copied verbatim from the Reproducible Builds template. Maybe we should change it to UPPERCASE?
