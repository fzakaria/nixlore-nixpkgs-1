From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 21:14:45 +0000
Message-ID: <289865.rc1496519425@nixpkgs.nixlore.dev>
In-Reply-To: <289865.patch.a192e7a71260@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev> <289865.patch.a192e7a71260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#discussion_r1496519425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbdime/default.nix b/pkgs/development/python-modules/nbdime/default.nix
> @@ -39,48 +32,42 @@ buildPythonPackage rec {
> [...]
> -    "test_inline_merge_source_add"
> -    "test_inline_merge_source_patches"
> -    "test_inline_merge_source_replace"
> -    "test_inline_merge_cells_insertion"
> -    "test_inline_merge_cells_replacement"
> -    "test_interrogate_filter_no_repo"
> -    "test_merge_input_strategy_inline"
> +    "test_git_diffdriver"

we should add a short comment if we update the failed test list
