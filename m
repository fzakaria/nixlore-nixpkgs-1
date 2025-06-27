From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endgame-singularity: 1.1 -> 1.1-unstable-2025-06-04
Date: Fri, 27 Jun 2025 15:58:06 +0000
Message-ID: <418384.rc2172337066@nixpkgs.nixlore.dev>
In-Reply-To: <418384.patch.c5e39b94ef77@nixpkgs.nixlore.dev>
References: <418384@nixpkgs.nixlore.dev> <418384.patch.c5e39b94ef77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418384#discussion_r2172337066
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endgame-singularity/package.nix b/pkgs/by-name/en/endgame-singularity/package.nix
> @@ -10,13 +10,13 @@
> [...]
> +  version = "1.1-unstable-2025-06-04";
>  
>    main_src = fetchFromGitHub {
>      owner = "singularity";
>      repo = "singularity";
> -    rev = "8bbc2322ad1a0e83f78f5af731dfa97b6bd63f9c";
> -    hash = "sha256-HiFE746JtGjZJbiKhB3ubfb376tJmz78jUfdu3/RQic=";
> +    rev = "0562c14119b4c88cb8bf81e636624abf5c7c4f83";

Should probably also be on a non-hash-rev, i.e. the 1.1 tag?

nvm. that's what you do in the other PR :D
