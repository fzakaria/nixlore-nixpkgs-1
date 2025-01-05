From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: replace `git` with `gitMinimal`
Date: Sun, 05 Jan 2025 09:44:02 +0000
Message-ID: <370895.rc1903234161@nixpkgs.nixlore.dev>
In-Reply-To: <370895.rc1903166036@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev> <370895.rc1903166036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895#discussion_r1903234161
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

Yeah, looking at the features that minimal disables, they don't seem to interfere with git_aggregator that much https://github.com/NixOS/nixpkgs/blob/d29ab98cd4a70a387b8ceea3e930b3340d41ac5a/pkgs/applications/version-management/git/default.nix#L39C1-L41C134
