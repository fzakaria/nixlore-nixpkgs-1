From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ineffassign: fix build
Date: Tue, 22 Oct 2024 09:42:20 +0000
Message-ID: <350398.rc1810377316@nixpkgs.nixlore.dev>
In-Reply-To: <350398.patch.65ed427ce950@nixpkgs.nixlore.dev>
References: <350398@nixpkgs.nixlore.dev> <350398.patch.65ed427ce950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350398#discussion_r1810377316
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/ineffassign/package.nix b/pkgs/by-name/in/ineffassign/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "gordonklaus";
> +    repo = "ineffassign";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-JVrAIspRL6XvDd/AnPFt9IJPQ0hY1KPwXvldAfwYkzU=";
> +  };
> +
> +  patches = [
> +    ./0001-fix-build.patch

Add a comment explaining why.
