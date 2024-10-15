From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snakemake: 8.20.1 -> 8.23.0
Date: Tue, 15 Oct 2024 09:53:27 +0000
Message-ID: <348616.rc1800832243@nixpkgs.nixlore.dev>
In-Reply-To: <348616.rc1800756326@nixpkgs.nixlore.dev>
References: <348616@nixpkgs.nixlore.dev> <348616.rc1800756326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348616#discussion_r1800832243
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda-inject/default.nix b/pkgs/development/python-modules/conda-inject/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "conda_inject"
> +  ];
> +
> +  # no tests
> +  doCheck = false;
> +
> +  meta = {
> +    description = "Helper functions for injecting a conda environment into the current python environment (by modifying sys.path, without actually changing the current python environment";

Sure, I have missed that.
