From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 12:02:34 +0000
Message-ID: <290706.rc1508891298@nixpkgs.nixlore.dev>
In-Reply-To: <290706.patch.4a4071eaeb1f@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev> <290706.patch.4a4071eaeb1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#discussion_r1508891298
X-GitHub-Login: katrinafyi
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

what's husky used for?
