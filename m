From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snakemake: 8.20.1 -> 8.23.0
Date: Tue, 15 Oct 2024 18:28:43 +0000
Message-ID: <348616.rc1801714662@nixpkgs.nixlore.dev>
In-Reply-To: <348616.patch.a019ba32e53c@nixpkgs.nixlore.dev>
References: <348616@nixpkgs.nixlore.dev> <348616.patch.a019ba32e53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348616#discussion_r1801714662
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
> @@ -23,8 +27,11 @@ python3.pkgs.buildPythonApplication rec {
>        --replace-fail '"unit_tests/templates"' '"'"$PWD"'/snakemake/unit_tests/templates"'
>    '';
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> +  build-system = [];

https://github.com/snakemake/snakemake/blob/1874fa86b1ebf52ece6646f32d4a3ed025499183/pyproject.toml#L1-L6
