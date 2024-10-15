From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snakemake: 8.20.1 -> 8.23.0
Date: Tue, 15 Oct 2024 18:30:11 +0000
Message-ID: <348616.rc1801716456@nixpkgs.nixlore.dev>
In-Reply-To: <348616.rc1800744489@nixpkgs.nixlore.dev>
References: <348616@nixpkgs.nixlore.dev> <348616.rc1800744489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348616#discussion_r1801716456
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
> @@ -69,7 +73,9 @@ python3.pkgs.buildPythonApplication rec {
>      snakemake-executor-plugin-cluster-generic
>      snakemake-storage-plugin-fs
>      stress
> +    versionCheckHook

sounds like a future treewide :+1:
