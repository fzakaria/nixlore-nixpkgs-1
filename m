From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-find-repos: init at 2.1.0
Date: Wed, 05 Jun 2024 08:56:00 +0000
Message-ID: <310098.rc1627297782@nixpkgs.nixlore.dev>
In-Reply-To: <310098.rc1626794007@nixpkgs.nixlore.dev>
References: <310098@nixpkgs.nixlore.dev> <310098.rc1626794007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310098#discussion_r1627297782
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/git-find-repos/default.nix b/pkgs/development/python-modules/git-find-repos/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  build-system = [ setuptools-scm ];
> +
> +  meta = {
> +    description = "A simple CLI tool for finding git repositories";
> +    homepage = "https://github.com/acroz/git-find-repos";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.yajo ];
> +  };

AFAICS [it shouldn't be necessary](https://nix.dev/manual/nix/2.22/command-ref/new-cli/nix3-run#description) if the binary name equals the derivation's `pname`, and that's the case here. Is there any other additional reason to set `mainProgram` here?

Thanks!
