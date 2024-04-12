From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Fri, 12 Apr 2024 13:15:05 +0000
Message-ID: <296461.rc1562536654@nixpkgs.nixlore.dev>
In-Reply-To: <296461.rc1562283384@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.rc1562283384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1562536654
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libmambapy/default.nix b/pkgs/development/python-modules/libmambapy/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    reproc
> +    libsolv-with-conda
> +    curl
> +    zstd
> +    bzip2
> +  ];
> +
> +  src = fetchFromGitHub {

@EricTheMagician cf. the references from https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1561763942 as to "why"
