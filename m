From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 02:32:36 +0000
Message-ID: <317772.rc1630551358@nixpkgs.nixlore.dev>
In-Reply-To: <317772.rc1630550475@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.rc1630550475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1630551358
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -55,6 +56,7 @@
>  let
>    release-lib = import ./release-lib.nix {
>      inherit supportedSystems scrubJobs nixpkgsArgs;
> +    packageSet = nixpkgs.legacyPackages.${system};

Yeah, I'm trying to remove that but git problems.
