From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: replace `git` with `gitMinimal`
Date: Sat, 04 Jan 2025 23:15:38 +0000
Message-ID: <370895.rc1903166036@nixpkgs.nixlore.dev>
In-Reply-To: <370895.patch.31d810e933e3@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev> <370895.patch.31d810e933e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895#discussion_r1903166036
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-aggregator/package.nix b/pkgs/by-name/gi/git-aggregator/package.nix
> @@ -21,13 +21,13 @@ python3Packages.buildPythonApplication rec {
>    propagatedBuildInputs = with python3Packages; [
>      argcomplete
>      colorama
> -    git
> +    gitMinimal
>      kaptan
>      requests
>    ];

I am not sure that git-aggregator can do with minimal git at runtime. I haven't checked yet but this needs to be looked into
