From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Fri, 04 Jul 2025 20:46:24 +0000
Message-ID: <377405.rc2186101928@nixpkgs.nixlore.dev>
In-Reply-To: <377405.patch.129c4bfbbc5e@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.patch.129c4bfbbc5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r2186101928
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  version = "0.12.7";
> +  pyproject = true;
> +
> +  # NOTE: there is a PR open on the upstream repository for the Cargo.lock file.
> +  # After that is merged we can change the owner and rev to the upstream
> +  # repository instead of a fork.
> +  src = fetchFromGitHub {
> +    owner = "PrestonHager";

Upstream repository has merged the PR for removing Cargo.lock. Please use https://github.com/suo/lintrunner now. See https://github.com/suo/lintrunner/pull/83#event-18440834096
