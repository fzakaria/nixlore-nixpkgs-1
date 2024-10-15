From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snakemake: 8.20.1 -> 8.23.0
Date: Tue, 15 Oct 2024 11:54:10 +0000
Message-ID: <348616.rc1801022367@nixpkgs.nixlore.dev>
In-Reply-To: <348616.rc1800763171@nixpkgs.nixlore.dev>
References: <348616@nixpkgs.nixlore.dev> <348616.rc1800763171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348616#discussion_r1801022367
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
> @@ -1,18 +1,21 @@
> [...]
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "snakemake";
> -  version = "8.20.1";
> -  format = "setuptools";
> +  version = "8.23.0";
> +
> +  pyproject = true;

Done
