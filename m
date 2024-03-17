From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 00:28:12 +0000
Message-ID: <296461.rc1527378204@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.e3ab5cc985b3@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.e3ab5cc985b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527378204
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/conda-package-streaming/default.nix b/pkgs/development/python-modules/conda-package-streaming/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "conda";
> +    repo = "conda-package-streaming";
> +    rev = "v${version}";
> +    hash = "sha256-UTql2M+9eFDuHOwLYYKJ751wEcOfLJYzfU6+WF8Je2g=";
> +  };
> +
> +  pyproject = true;

Please move `pyproject = ...` up to after `version`
