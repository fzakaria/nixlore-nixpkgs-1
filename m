From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init MultiQC at 1.23
Date: Sun, 04 Aug 2024 15:49:09 +0000
Message-ID: <284361.rc1703270161@nixpkgs.nixlore.dev>
In-Reply-To: <284361.rc1703251286@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev> <284361.rc1703251286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361#discussion_r1703270161
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multiqc/default.nix b/pkgs/development/python-modules/multiqc/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  pytest,
> +  pytest-cov,
> +  ruff,
> +  types-markdown,
> +  types-pyyaml,
> +  types-requests,
> +  types-tqdm,
> +pytestCheckHook,

Sorry, had to go back to format everything with `nixfmt`
