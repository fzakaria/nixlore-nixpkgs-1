From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-find-repos: init at 2.1.0
Date: Mon, 13 May 2024 08:46:33 +0000
Message-ID: <310098.rc1598100342@nixpkgs.nixlore.dev>
In-Reply-To: <310098.rc1596805672@nixpkgs.nixlore.dev>
References: <310098@nixpkgs.nixlore.dev> <310098.rc1596805672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310098#discussion_r1598100342
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-find-repos/default.nix b/pkgs/development/python-modules/git-find-repos/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "acroz";
> +    repo = "git-find-repos";
> +    rev = version;
> +    sha256 = "sha256-4TuZlt6XH4//DBHPuIMl/i3Tp6Uft62dGCTAuZ2rseE=";
> +  };
> +
> +  build-system = [setuptools-scm];

Thanks! Honestly I'd expect some out-of-the-box pre-commit or treefmt integration at this point if nixpkgs cares about formatting.

Done manually nevertheless.
