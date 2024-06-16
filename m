From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: refactor
Date: Sun, 16 Jun 2024 20:43:44 +0000
Message-ID: <320317.rc1641976239@nixpkgs.nixlore.dev>
In-Reply-To: <320317.rc1641921393@nixpkgs.nixlore.dev>
References: <320317@nixpkgs.nixlore.dev> <320317.rc1641921393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320317#discussion_r1641976239
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    python3
> +  ];
> +
> +  doCheck = true;
> +
> +  sourceRoot = "SPAdes-${finalAttrs.version}/src";
> +
> +  env.CXXFLAGS = toString [

i can't find env in the docs :skull:
nix* docs as good as always
