From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 14:26:28 +0000
Message-ID: <290706.rc1509084761@nixpkgs.nixlore.dev>
In-Reply-To: <290706.rc1508891298@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.rc1508891298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1509084761
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compiler-explorer/package.nix b/pkgs/by-name/co/compiler-explorer/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +    owner = "compiler-explorer";
> +    repo = "compiler-explorer";
> +    rev = "gh-${version}";
> +    hash = "sha256-e8G1WNII61FWGscxSTlB2GvDP5e3945AslDP2h4jr2k=";
> +  };
> +  npmDepsHash = "sha256-8e8JtVeJXx1NxwYlN4SRJB2K/RJv9plnAwlRNWHWD1M=";
> +
> +  nativeBuildInputs = [ nodejs_20 typescript husky rsync ];

It was required while building godbolt, if it was not there it gave an error, I can try removing and seeing what happens, since I did a lot of trial-error. if it seems to not be an issue so I'll remove it :)
