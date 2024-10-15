From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snakemake: 8.20.1 -> 8.23.0
Date: Tue, 15 Oct 2024 11:33:17 +0000
Message-ID: <348616.rc1800993644@nixpkgs.nixlore.dev>
In-Reply-To: <348616.rc1800763171@nixpkgs.nixlore.dev>
References: <348616@nixpkgs.nixlore.dev> <348616.rc1800763171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348616#discussion_r1800993644
X-GitHub-Login: natsukium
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

Yes, please. We should not rely on implicit input.
