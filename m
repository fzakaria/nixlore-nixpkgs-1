From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cppadcodegen: init at 2.5.0, python3Packages.pycppad: init at 1.2.4, pinocchio: add cppadcodegen support, eigenpy: clean, coal: clean
Date: Mon, 17 Mar 2025 18:35:05 +0000
Message-ID: <390728.rc1999397200@nixpkgs.nixlore.dev>
In-Reply-To: <390728.patch.b8c838b5e855@nixpkgs.nixlore.dev>
References: <390728@nixpkgs.nixlore.dev> <390728.patch.b8c838b5e855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390728#discussion_r1999397200
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppadcodegen/package.nix b/pkgs/by-name/cp/cppadcodegen/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-na8o+bqzign2nSk5AQdkIVQm3CIb0oFqEneGnYKQDyg=";
> +  };
> +
> +  patches = [
> +    # Use gtest from nixpkgs instead of downloading it from github
> +    # ref https://github.com/joaoleal/CppADCodeGen/pull/90
> +    ./90.patch

This is more of a question than a change request, but shouldn't it be better to give a descriptive name for the patch (maybe the PR name)?
