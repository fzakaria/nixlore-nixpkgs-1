From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.langgraph-checkpoint-duckdb: removed
Date: Fri, 04 Apr 2025 19:15:47 +0000
Message-ID: <396094.rc2029316657@nixpkgs.nixlore.dev>
In-Reply-To: <396094.patch.5f62a3f0a711@nixpkgs.nixlore.dev>
References: <396094@nixpkgs.nixlore.dev> <396094.patch.5f62a3f0a711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396094#discussion_r2029316657
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -349,6 +349,7 @@ mapAliases ({
>    lammps-cython = throw "lammps-cython no longer builds and is unmaintained"; # added 2021-07-04
>    langchain-standard-tests = langchain-tests; # added 2025-01-22
>    langchainplus-sdk = langsmith; # added 2023-08-01
> +  langgraph-checkpoint-duckdb = throw "langgraph-checkpoint-duckdb has been removed as of langgraph 0.2.63"; # added 2024-01-07

Are you sure about the date ?
