From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sun, 08 Dec 2024 09:24:42 +0000
Message-ID: <362844.rc1874718034@nixpkgs.nixlore.dev>
In-Reply-To: <362844.rc1874626684@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev> <362844.rc1874626684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#discussion_r1874718034
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
> @@ -0,0 +1,125 @@
> [...]
> +  groupByKernel =
> +    systemPaths:
> +    let
> +      systemPaths' = builtins.map _processSystemPath systemPaths;
> +
> +      filterKernel =
> +        kernel:
> +        lib.unique (

Thanks for the tips. I made the proposed changes.
