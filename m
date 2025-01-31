From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Fri, 31 Jan 2025 22:25:27 +0000
Message-ID: <377405.rc1938048320@nixpkgs.nixlore.dev>
In-Reply-To: <377405.rc1933864667@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.rc1933864667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r1938048320
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lintrunner/default.nix b/pkgs/development/python-modules/lintrunner/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  # NOTE: there is a PR open on the upstream repository for the Cargo.lock file.
> +  # After that is merged we can change the owner and rev to the upstream
> +  # repository instead of a fork.
> +  src = fetchFromGitHub {
> +    owner = "PrestonHager";
> +    repo = pname;
> +    rev = "main";
> +    #rev = "v${version}";

Unsure what you mean by `fetchpatch2`? I'd like to use patches instead of a fork of the repository, but I could not get a `git diff --cached > file.patch` to work locally, probably doing something wrong.
