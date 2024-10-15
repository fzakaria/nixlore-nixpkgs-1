From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snakemake: 8.20.1 -> 8.23.0
Date: Tue, 15 Oct 2024 09:12:12 +0000
Message-ID: <348616.rc1800762757@nixpkgs.nixlore.dev>
In-Reply-To: <348616.patch.a019ba32e53c@nixpkgs.nixlore.dev>
References: <348616@nixpkgs.nixlore.dev> <348616.patch.a019ba32e53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348616#discussion_r1800762757
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
> @@ -80,38 +87,53 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    "test_storage"
> -    "test_default_storage"
> -    "test_output_file_cache_storage"
> -    # requires peppy and eido
> -    "test_pep"
> -    "test_modules_peppy"
> -    # requires perl
> -    "test_shadow"

could you preserve these two comments?
