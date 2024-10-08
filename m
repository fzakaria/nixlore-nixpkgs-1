From: "mahtaran" <mahtaran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-git-committers-plugin-2: init at 2.4.1
Date: Tue, 08 Oct 2024 23:45:44 +0000
Message-ID: <344615.rc1792624359@nixpkgs.nixlore.dev>
In-Reply-To: <344615.rc1790204987@nixpkgs.nixlore.dev>
References: <344615@nixpkgs.nixlore.dev> <344615.rc1790204987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344615#discussion_r1792624359
X-GitHub-Login: mahtaran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-git-committers-plugin-2/default.nix b/pkgs/development/python-modules/mkdocs-git-committers-plugin-2/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  propagatedBuildInputs = [
> +    gitpython
> +    mkdocs
> +    requests
> +  ];
> +
> +  pythonImportsCheck = [ "mkdocs_git_committers_plugin_2" ];
> +

Hmmm, the upstream package does not have any test suite, and since it is a plugin that has to do with Git history, mocking one would be pretty complicated I feel. I explicitly disabled the check for now, but if there's any better way to do it, please let me know!
