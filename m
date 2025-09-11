From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lintrunner: init at 0.12.7
Date: Thu, 11 Sep 2025 03:34:14 +0000
Message-ID: <377405.rc2338422177@nixpkgs.nixlore.dev>
In-Reply-To: <377405.rc2138513494@nixpkgs.nixlore.dev>
References: <377405@nixpkgs.nixlore.dev> <377405.rc2138513494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377405#discussion_r2338422177
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lintrunner/package.nix b/pkgs/by-name/li/lintrunner/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "lintrunner";
> +  version = "0.12.7";
> +  pyproject = true;
> +
> +  # NOTE: there is a PR open on the upstream repository for the Cargo.lock file.

Fetch patch is definitely a better option. However, I was new at Nix at the original time I made this PR so I had no idea how to get the patch to apply correctly. This is resolved now though as the upstream repository has been updated now.
