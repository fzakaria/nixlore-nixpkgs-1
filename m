From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.picologging: fix build; python313Packages.psycopg: 3.2.3 -> 3.2.4 ; litestar: build for all python version
Date: Mon, 20 Jan 2025 10:34:22 +0000
Message-ID: <374977.rc1922179452@nixpkgs.nixlore.dev>
In-Reply-To: <374977.patch.527405539523@nixpkgs.nixlore.dev>
References: <374977@nixpkgs.nixlore.dev> <374977.patch.527405539523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374977#discussion_r1922179452
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -34,13 +34,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "psycopg";
> -    repo = pname;
> -    tag = version;
> -    hash = "sha256-vcUZvQeD5MnEM02phk73I9dpf0Eug95V7Rspi0s6S2M=";
> +    repo = "psycopg";
> +    tag = "pool-${version}";

What's the reason of change to the `pool-<version>` tag ? It should be at mentioned in the commit description. Or even better, moved to the separate commit.
