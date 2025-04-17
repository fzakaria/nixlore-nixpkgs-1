From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rq: fix tests
Date: Thu, 17 Apr 2025 23:42:39 +0000
Message-ID: <399614.rc2049760825@nixpkgs.nixlore.dev>
In-Reply-To: <399614.patch.16dbeb2d9412@nixpkgs.nixlore.dev>
References: <399614@nixpkgs.nixlore.dev> <399614.patch.16dbeb2d9412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399614#discussion_r2049760825
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
> @@ -48,18 +48,24 @@ buildPythonPackage rec {
> [...]
> -  disabledTests = [
> -    # https://github.com/rq/rq/commit/fd261d5d8fc0fe604fa396ee6b9c9b7a7bb4142f
> -    "test_clean_large_registry"
> -  ];
> +  disabledTests =
> +    [
> +      # https://github.com/rq/rq/commit/fd261d5d8fc0fe604fa396ee6b9c9b7a7bb4142f
> +      "test_clean_large_registry"

The linked commit is part of version 2.2?
